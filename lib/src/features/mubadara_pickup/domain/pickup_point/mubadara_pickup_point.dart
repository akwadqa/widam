import 'package:freezed_annotation/freezed_annotation.dart';

import 'pickup_point_coordinates.dart';
import 'pickup_point_next_slot.dart';

part 'mubadara_pickup_point.freezed.dart';
part 'mubadara_pickup_point.g.dart';

/// A point listed by `get_pickup_points`. Ineligible points carry a [reason].
@freezed
abstract class MubadaraPickupPoint with _$MubadaraPickupPoint {
  const MubadaraPickupPoint._();

  const factory MubadaraPickupPoint({
    required String pickupPointId,
    required String? pickupPointName,
    required String? location,
    required String? description,
    required String? address,
    required String? fromTime,
    required String? toTime,
    required PickupPointCoordinates? coordinates,
    required PickupPointNextSlot? nextAvailable,
    required String? reason,
  }) = _MubadaraPickupPoint;

  factory MubadaraPickupPoint.fromJson(Map<String, dynamic> json) =>
      _$MubadaraPickupPointFromJson(json);

  PickupIneligibleReason? get ineligibleReason =>
      PickupIneligibleReason.fromApi(reason);
}

enum PickupIneligibleReason {
  notOfferedForItem('not_offered_for_item'),
  noSlotsConfigured('no_slots_configured'),
  insufficientStock('insufficient_stock'),
  noCapacity('no_capacity');

  const PickupIneligibleReason(this.apiValue);
  final String apiValue;

  static PickupIneligibleReason? fromApi(String? value) {
    for (final reason in values) {
      if (reason.apiValue == value) return reason;
    }
    return null;
  }
}
