import 'package:freezed_annotation/freezed_annotation.dart';

part 'pickup_point_next_slot.freezed.dart';
part 'pickup_point_next_slot.g.dart';

/// The first bookable date and slot at a pickup point.
@freezed
abstract class PickupPointNextSlot with _$PickupPointNextSlot {
  const factory PickupPointNextSlot({
    required String? date,
    required String? dateFormatted,
    required String? timeSlotId,
    required String? timeFormatted,
  }) = _PickupPointNextSlot;

  factory PickupPointNextSlot.fromJson(Map<String, dynamic> json) =>
      _$PickupPointNextSlotFromJson(json);
}
