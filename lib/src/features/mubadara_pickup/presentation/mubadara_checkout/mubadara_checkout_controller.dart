import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../addresses/application/local_location_info.dart';
import '../../../addresses/domain/address/address.dart';
import '../../../addresses/presentation/maps/address_selector_button/address_selector_button_controller.dart';
import '../../../cart/data/cart_repository.dart';
import '../../../cart/domain/cart/cart.dart';
import '../../../cart/domain/cart/fulfilment/fulfilment.dart';
import '../../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
import '../../../cart/presentation/cart_body/cart_controller.dart';
import '../../data/mubadara_pickup_repository.dart';
import '../utils/mubadara_pickup_errors.dart';
import 'mubadara_checkout_state.dart';

part 'mubadara_checkout_controller.g.dart';

/// Checkout of a Mubadara cart that offers delivery and pickup.
///
/// Every choice is saved on the cart right away (the server checks stock,
/// capacity and the collector), and the screen reads the cart's `fulfilment`
/// block to know what is still missing.
@riverpod
class MubadaraCheckoutController extends _$MubadaraCheckoutController {
  int _latestPointsRequest = 0;
  int _latestSlotsRequest = 0;

  MubadaraCheckoutState get _current => state;

  @override
  MubadaraCheckoutState build() {
    final cart = ref.read(cartControllerProvider).asData?.value;
    final fulfilment = cart?.fulfilment;
    if (cart != null && fulfilment != null && fulfilment.isPickup) {
      Future.microtask(() => _loadPickupChoices(cart));
    }
    return MubadaraCheckoutState(
      pickupDate: fulfilment?.isPickup == true ? fulfilment?.deliveryDate : null,
      notices: fulfilment?.notices ?? const [],
    );
  }

  Cart? get _cart => ref.read(cartControllerProvider).asData?.value;

  // ---------------------------------------------------------------- mode

  Future<void> selectMode(FulfilmentMode mode) async {
    final cart = _cart;
    if (cart == null || cart.fulfilment?.fulfilmentMode == mode) return;
    final updated = await _updateCart(pickup: mode.pickupFlag);
    if (updated == null || !ref.mounted) return;
    _bumpRequests();
    state = _current.copyWith(
      pickupSlots: const AsyncData(null),
      pickupDate: null,
      deliveryDate: null,
    );
    if (mode == FulfilmentMode.pickup) {
      await _loadPickupChoices(updated);
    }
  }

  // -------------------------------------------------------------- pickup

  Future<void> reloadPickupChoices() async {
    final cart = _cart;
    if (cart == null) return;
    await _loadPickupChoices(cart);
  }

  Future<void> selectPickupPoint(String pickupPointId) async {
    if (_cart?.fulfilment?.pickupPointId == pickupPointId) return;
    final updated = await _updateCart(
      pickup: FulfilmentMode.pickup.pickupFlag,
      mubadaraPickupPoint: pickupPointId,
    );
    if (updated == null || !ref.mounted) return;
    // The server picks the first free slot of the point.
    state = _current.copyWith(pickupDate: updated.fulfilment?.deliveryDate);
    await _loadPickupSlots(updated.quotationId, pickupPointId);
  }

  void showPickupDate(String date) {
    state = _current.copyWith(pickupDate: date);
  }

  Future<void> selectPickupSlot(
      {required String date, required String timeSlotId}) async {
    final fulfilment = _cart?.fulfilment;
    if (fulfilment?.deliveryDate == date &&
        fulfilment?.timeSlotId == timeSlotId) {
      return;
    }
    await _updateCart(
      pickup: FulfilmentMode.pickup.pickupFlag,
      deliveryDate: date,
      timeSlot: timeSlotId,
    );
  }

  Future<void> setCollectorMyself() async {
    if (_cart?.fulfilment?.collector?.collectorType == CollectorType.myself) {
      return;
    }
    await _updateCart(
      pickup: FulfilmentMode.pickup.pickupFlag,
      collectorType: CollectorType.myself.apiValue,
    );
  }

  /// Returns whether the collector was saved.
  Future<bool> setCollectorSomeoneElse(
      {required String name, required String qid}) async {
    final updated = await _updateCart(
      pickup: FulfilmentMode.pickup.pickupFlag,
      collectorType: CollectorType.someoneElse.apiValue,
      collectorName: name,
      collectorQid: qid,
    );
    return updated != null;
  }

  /// Sets or replaces one line's QID and its photo. Returns whether it was
  /// saved.
  Future<bool> setLineQid(
      {required String row, required String qid, required XFile file}) async {
    final updated = await _updateCart(row: row, qid: qid, file: file);
    return updated != null;
  }

  // ------------------------------------------------------------ delivery

  void showDeliveryDate(String date) {
    state = _current.copyWith(deliveryDate: date);
  }

  Future<void> selectDeliverySlot(
      {required String date, required String timeSlotId}) async {
    await _updateCart(deliveryDate: date, timeSlot: timeSlotId);
  }

  Future<void> changeAddress(Address address) async {
    final updated = await _updateCart(shippingAddressId: address.addressId);
    if (updated == null || !ref.mounted) return;
    final warehouseId = ref.read(localLocationInfoProvider).warehouseId;
    if (warehouseId != address.warehouse?.warehouseId) {
      await ref
          .read(addressSelectorButtonControllerProvider.notifier)
          .onAddressSelected(address);
    }
  }

  // ------------------------------------------------------------- payment

  Future<void> setPaymentMethod({
    required bool useWalletBalance,
    required String paymentMethodId,
    required String? paymentTokenId,
  }) async {
    await _updateCart(
      useWalletBalance: useWalletBalance ? 1 : 0,
      paymentMethodId: paymentMethodId,
      paymentTokenId: paymentTokenId,
      paymentToken: paymentTokenId != null ? 1 : null,
    );
  }

  /// After `place_order` refused the cart, reloads it with its points and
  /// slots so the screen shows what changed.
  Future<void> refreshAfterOrderError() async {
    await ref.read(cartControllerProvider.notifier).refresh();
    if (!ref.mounted) return;
    final cart = _cart;
    if (cart?.fulfilment?.isPickup == true && cart != null) {
      await _loadPickupChoices(cart);
    }
  }

  // ------------------------------------------------------------- helpers

  void _bumpRequests() {
    _latestPointsRequest++;
    _latestSlotsRequest++;
  }

  Future<void> _loadPickupChoices(Cart cart) async {
    final pickupPointId = cart.fulfilment?.pickupPointId;
    await Future.wait([
      _loadPickupPoints(cart.quotationId),
      if (pickupPointId != null)
        _loadPickupSlots(cart.quotationId, pickupPointId),
    ]);
  }

  Future<void> _loadPickupPoints(String quotationId) async {
    final requestId = ++_latestPointsRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestPointsRequest;
    final repository = ref.read(mubadaraPickupRepositoryProvider);
    state = _current.copyWith(pickupPoints: const AsyncLoading());
    try {
      final points = await repository.getPickupPoints(quotationId: quotationId);
      if (isOutdated()) return;
      state = _current.copyWith(pickupPoints: AsyncData(points));
    } catch (e, st) {
      if (isOutdated()) return;
      state = _current.copyWith(pickupPoints: AsyncError(e, st));
    }
  }

  Future<void> _loadPickupSlots(String quotationId, String pickupPointId) async {
    final requestId = ++_latestSlotsRequest;
    bool isOutdated() => !ref.mounted || requestId != _latestSlotsRequest;
    final repository = ref.read(mubadaraPickupRepositoryProvider);
    state = _current.copyWith(pickupSlots: const AsyncLoading());
    try {
      final slots = await repository.getPickupSlots(
          quotationId: quotationId, pickupPointId: pickupPointId);
      if (isOutdated()) return;
      final shownDate = _current.pickupDate;
      final hasShownDate = slots.dates.any((date) => date.date == shownDate);
      state = _current.copyWith(
        pickupSlots: AsyncData(slots),
        pickupDate: hasShownDate ? shownDate : slots.dates.firstOrNull?.date,
      );
    } catch (e, st) {
      if (isOutdated()) return;
      state = _current.copyWith(pickupSlots: AsyncError(e, st));
    }
  }

  /// Saves a change on the cart. Returns the new cart, or `null` on failure
  /// (the error is in `cartUpdate`).
  Future<Cart?> _updateCart({
    int? pickup,
    String? mubadaraPickupPoint,
    String? deliveryDate,
    String? timeSlot,
    String? collectorType,
    String? collectorName,
    String? collectorQid,
    String? row,
    String? qid,
    XFile? file,
    String? shippingAddressId,
    int? useWalletBalance,
    String? paymentMethodId,
    String? paymentTokenId,
    int? paymentToken,
  }) async {
    final repository = ref.read(cartRepositoryProvider);
    final warehouseId = ref.read(localLocationInfoProvider).warehouseId;
    state = _current.copyWith(cartUpdate: const AsyncLoading());
    try {
      final cart = await repository.updateCart(
        pickup: pickup,
        mubadaraPickupPoint: mubadaraPickupPoint,
        deliveryDate: deliveryDate,
        timeSlot: timeSlot,
        collectorType: collectorType,
        collectorName: collectorName,
        collectorQid: collectorQid,
        row: row,
        qid: qid,
        file: file,
        shippingAddressId: shippingAddressId,
        useWalletBalance: useWalletBalance,
        paymentMethodId: paymentMethodId,
        paymentTokenId: paymentTokenId,
        paymentToken: paymentToken,
        warehouseId: warehouseId,
      );
      if (!ref.mounted) return null;
      ref.read(cartControllerProvider.notifier).updateCart(cart);
      state = _current.copyWith(
        cartUpdate: const AsyncData(null),
        notices: cart?.fulfilment?.notices ?? const [],
      );
      return cart;
    } catch (e, st) {
      if (!ref.mounted) return null;
      state = _current.copyWith(cartUpdate: AsyncError(e, st));
      final code = MubadaraPickupErrorCode.fromError(e);
      if (code != null && code.invalidatesPickupChoices) {
        await refreshAfterOrderError();
      }
      return null;
    }
  }
}
