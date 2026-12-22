import 'package:freezed_annotation/freezed_annotation.dart';

part 'mubadara_pickup_slots.freezed.dart';
part 'mubadara_pickup_slots.g.dart';

/// The answer of `get_pickup_slots`: the dates and slots at one point.
@freezed
abstract class MubadaraPickupSlots with _$MubadaraPickupSlots {
  const factory MubadaraPickupSlots({
    required String pickupPointId,
    @Default(0) num cartTotalPcs,
    @Default(<MubadaraPickupDate>[]) List<MubadaraPickupDate> dates,
  }) = _MubadaraPickupSlots;

  factory MubadaraPickupSlots.fromJson(Map<String, dynamic> json) =>
      _$MubadaraPickupSlotsFromJson(json);
}

@freezed
abstract class MubadaraPickupDate with _$MubadaraPickupDate {
  const MubadaraPickupDate._();

  const factory MubadaraPickupDate({
    required String date,
    required String dateFormatted,
    @Default(<MubadaraPickupTimeSlot>[]) List<MubadaraPickupTimeSlot> timeSlots,
  }) = _MubadaraPickupDate;

  factory MubadaraPickupDate.fromJson(Map<String, dynamic> json) =>
      _$MubadaraPickupDateFromJson(json);

  bool get hasBookableSlot => timeSlots.any((slot) => slot.isBookable);
}

/// Capacity is counted in pieces; a slot can be chosen only while
/// [timeslotOverload] is `0`.
@freezed
abstract class MubadaraPickupTimeSlot with _$MubadaraPickupTimeSlot {
  const MubadaraPickupTimeSlot._();

  const factory MubadaraPickupTimeSlot({
    required String timeSlotId,
    required String? fromTime,
    required String? toTime,
    required String timeFormatted,
    required num? remainingPcs,
    @Default(0) int timeslotOverload,
  }) = _MubadaraPickupTimeSlot;

  factory MubadaraPickupTimeSlot.fromJson(Map<String, dynamic> json) =>
      _$MubadaraPickupTimeSlotFromJson(json);

  bool get isBookable => timeslotOverload == 0;
}
