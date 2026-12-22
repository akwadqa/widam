import 'package:freezed_annotation/freezed_annotation.dart';

part 'pickup_point_coordinates.freezed.dart';
part 'pickup_point_coordinates.g.dart';

/// A pickup point's map pin. Both values are `null` when the point has none.
@freezed
abstract class PickupPointCoordinates with _$PickupPointCoordinates {
  const PickupPointCoordinates._();

  const factory PickupPointCoordinates({
    @JsonKey(fromJson: _toDouble) required double? latitude,
    @JsonKey(fromJson: _toDouble) required double? longitude,
  }) = _PickupPointCoordinates;

  factory PickupPointCoordinates.fromJson(Map<String, dynamic> json) =>
      _$PickupPointCoordinatesFromJson(json);

  bool get hasLocation => latitude != null && longitude != null;
}

double? _toDouble(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}
