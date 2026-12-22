import 'package:freezed_annotation/freezed_annotation.dart';

import 'fulfilment_collector.dart';
import 'fulfilment_notice.dart';

part 'fulfilment.freezed.dart';
part 'fulfilment.g.dart';

/// The `fulfilment` block of a cart whose Mubadara allows pickup.
///
/// Carts of any other kind don't have it, so `Cart.fulfilment` is `null`.
@freezed
abstract class Fulfilment with _$Fulfilment {
  const Fulfilment._();

  const factory Fulfilment({
    required String? mode,
    @Default(0) int deliveryAvailable,
    @Default(0) int pickupAvailable,
    @Default(<FulfilmentNotice>[]) List<FulfilmentNotice> notices,
    required String? pickupPointId,
    required String? deliveryDate,
    required String? timeSlotId,
    required FulfilmentCollector? collector,
    @Default(<String>[]) List<String> rowsMissingQid,
    @Default(<String>[]) List<String> missing,
    @Default(0) int readyForCheckout,
  }) = _Fulfilment;

  factory Fulfilment.fromJson(Map<String, dynamic> json) =>
      _$FulfilmentFromJson(json);

  FulfilmentMode get fulfilmentMode => FulfilmentMode.fromApi(mode);

  bool get isPickup => fulfilmentMode == FulfilmentMode.pickup;

  bool get isDeliveryAvailable => deliveryAvailable == 1;

  bool get isPickupAvailable => pickupAvailable == 1;

  bool get isReadyForCheckout => readyForCheckout == 1;

  List<FulfilmentMissing> get missingFields =>
      missing.map(FulfilmentMissing.fromApi).nonNulls.toList();
}

enum FulfilmentMode {
  delivery('delivery'),
  pickup('pickup');

  const FulfilmentMode(this.apiValue);
  final String apiValue;

  /// The value of the cart's `pickup` parameter for this mode.
  int get pickupFlag => this == FulfilmentMode.pickup ? 1 : 0;

  static FulfilmentMode fromApi(String? value) =>
      value == FulfilmentMode.pickup.apiValue
          ? FulfilmentMode.pickup
          : FulfilmentMode.delivery;
}

/// What the cart still needs before a pickup order can be placed.
enum FulfilmentMissing {
  pickupPoint('pickup_point'),
  timeSlot('time_slot'),
  collector('collector'),
  collectorDetails('collector_details'),
  lineQid('line_qid');

  const FulfilmentMissing(this.apiValue);
  final String apiValue;

  static FulfilmentMissing? fromApi(String value) {
    for (final missing in values) {
      if (missing.apiValue == value) return missing;
    }
    return null;
  }
}
