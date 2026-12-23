import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:widam/src/common_models/coordinates/coordinates.dart';
import 'package:widam/src/features/time_slots/domain/geofence_details/time_slot.dart';

import '../../../cart/domain/cart/delivery_type.dart';
import '../../../time_slots/domain/geofence_details/date.dart';

part 'pickup_details.freezed.dart';
part 'pickup_details.g.dart';

@freezed
abstract class PickupDetails with _$PickupDetails {
  factory PickupDetails({
    required String? pickupPoint,
    // Orders placed without a slot send the date or the slot with null values.
    @JsonKey(fromJson: _dateFromJson) required Date? pickupDate,
    @JsonKey(fromJson: timeSlotOrNullFromJson)
    required TimeSlot? pickupTimeSlot,
    // Pickup points without a map pin send null latitude and longitude.
    @JsonKey(fromJson: _coordinatesFromJson) required Coordinates? coordinates,
  }) = _PickupDetails;

  factory PickupDetails.fromJson(Map<String, dynamic> json) =>
      _$PickupDetailsFromJson(json);
}

Date? _dateFromJson(Object? json) {
  if (json is! Map<String, dynamic> ||
      json['date'] == null ||
      json['date_formatted'] == null) {
    return null;
  }
  return Date.fromJson(json);
}

Coordinates? _coordinatesFromJson(Object? json) {
  if (json is! Map<String, dynamic> ||
      json['latitude'] == null ||
      json['longitude'] == null) {
    return null;
  }
  return Coordinates(
    latitude: json['latitude'].toString(),
    longitude: json['longitude'].toString(),
  );
}
