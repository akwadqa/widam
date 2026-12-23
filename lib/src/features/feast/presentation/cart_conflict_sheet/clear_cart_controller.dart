import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../addresses/application/local_location_info.dart';
import '../../../cart/application/cart_service.dart';
import '../../../cart/data/cart_repository.dart';
import '../../../cart/presentation/cart_body/cart_controller.dart';

part 'clear_cart_controller.g.dart';

@riverpod
class ClearCartController extends _$ClearCartController {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  /// Removes every line, one by one: the API has no call to empty the cart.
  Future<void> clear() async {
    if (state.isLoading) return;
    final repository = ref.read(cartRepositoryProvider);
    final cartController = ref.read(cartControllerProvider.notifier);
    final warehouseId = ref.read(localLocationInfoProvider).warehouseId;
    final cart = ref.read(cartControllerProvider).value;
    state = const AsyncLoading();
    try {
      for (final item in getAllCartItems(cart?.cartContent)) {
        final updatedCart = item.feast != null
            ? await repository.updateFeastLine(
                itemId: item.websiteItemId,
                quantity: 0,
                row: item.row,
                warehouseId: warehouseId)
            : await repository.deleteItemFromCart(
                itemId: item.websiteItemId,
                row: item.row,
                warehouseId: warehouseId);
        cartController.updateCart(updatedCart);
      }
      if (ref.mounted) state = const AsyncData(null);
    } catch (error, stackTrace) {
      if (ref.mounted) state = AsyncError(error, stackTrace);
    }
  }
}
