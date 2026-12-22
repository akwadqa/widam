import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:widam/src/common_models/coordinates/coordinates.dart';
import 'package:widam/src/features/app_data/domain/delivery_date/delivery_date.dart';

import '../../../items/domain/item_details/item_details.dart';
import '../../../time_slots/domain/geofence_details/time_slot.dart';

part 'delivery_type.freezed.dart';
part 'delivery_type.g.dart';

@freezed
abstract class DeliveryType with _$DeliveryType {
  factory DeliveryType({
    required String deliveryMethodId,
    required String deliveryMethodTitle,
    @JsonKey(fromJson: deliveryDateOrNullFromJson)
    required DeliveryDate? deliveryDate,
    @JsonKey(fromJson: timeSlotOrNullFromJson) required TimeSlot? timeSlot,
    required List<ItemDetails> websiteItems,
    required double deliveryCharges,
    required double subTotal,
    required Coordinates? coordinates,
    required String? pickupPointId,
  }) = _DeliveryType;

  factory DeliveryType.fromJson(Map<String, dynamic> json) =>
      _$DeliveryTypeFromJson(json);
}

/// The cart sends `{"date": null, "date_formatted": null}` until a date is
/// chosen.
DeliveryDate? deliveryDateOrNullFromJson(Object? json) {
  if (json is! Map<String, dynamic> ||
      json['date'] == null ||
      json['date_formatted'] == null) {
    return null;
  }
  return DeliveryDate.fromJson(json);
}

/// The cart sends `{"time_slot_id": null, "time_formatted": null}` until a
/// slot is chosen.
TimeSlot? timeSlotOrNullFromJson(Object? json) {
  if (json is! Map<String, dynamic> || json['time_formatted'] == null) {
    return null;
  }
  return TimeSlot.fromJson(json);
}
