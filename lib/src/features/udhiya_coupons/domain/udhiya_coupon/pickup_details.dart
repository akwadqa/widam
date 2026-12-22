import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:widam/src/common_models/coordinates/coordinates.dart';
import 'package:widam/src/features/time_slots/domain/geofence_details/time_slot.dart';

import '../../../time_slots/domain/geofence_details/date.dart';

part 'pickup_details.freezed.dart';
part 'pickup_details.g.dart';

@freezed
abstract class PickupDetails with _$PickupDetails {
  factory PickupDetails({
    required String pickupPoint,
    required Date pickupDate,
    required TimeSlot pickupTimeSlot,
    // Pickup points without a map pin send null latitude and longitude.
    @JsonKey(fromJson: _coordinatesFromJson) required Coordinates? coordinates,
  }) = _PickupDetails;

  factory PickupDetails.fromJson(Map<String, dynamic> json) =>
      _$PickupDetailsFromJson(json);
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
