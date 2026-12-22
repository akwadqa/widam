import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:widam/src/features/app_data/domain/delivery_date/delivery_date.dart';
import 'package:widam/src/common_models/coordinates/coordinates.dart';
import 'package:widam/src/features/cart/domain/cart/delivery_type.dart';
import '../../../../items/domain/item_details/item_details.dart';
import '../../../../time_slots/domain/geofence_details/time_slot.dart';

part 'pickup.freezed.dart';
part 'pickup.g.dart';

/// A pickup group of the cart.
///
/// A Mubadara pickup cart has one group that lists every line even before a
/// point or a slot is chosen, so the point, slot and date fields can be
/// missing. Udhiyah pickup groups always have them.
@freezed
abstract class Pickup with _$Pickup {
  const Pickup._();

  factory Pickup({
    required String? pickupPointId,
    required String? pickupPointName,
    required String? warehouse,
    required String? timeSlotGroup,
    required String? deliveryMethod,
    @JsonKey(fromJson: timeSlotOrNullFromJson) required TimeSlot? timeSlot,
    required String? location,
    required String? description,
    required String? address,
    required List<ItemDetails> websiteItems,
    @JsonKey(fromJson: deliveryDateOrNullFromJson)
    required DeliveryDate? deliveryDate,
    @Default(0) double deliveryCharges,
    @Default(0) double subTotal,
    @JsonKey(fromJson: _coordinatesFromJson) required Coordinates? coordinates,
  }) = _Pickup;

  factory Pickup.fromJson(Map<String, dynamic> json) => _$PickupFromJson(json);

  /// The group as a [DeliveryType], or `null` while its point, slot or date
  /// is not chosen yet.
  DeliveryType? toDeliveryType() {
    final pickupPointName = this.pickupPointName;
    final deliveryMethod = this.deliveryMethod;
    final deliveryDate = this.deliveryDate;
    final timeSlot = this.timeSlot;
    if (pickupPointName == null ||
        deliveryMethod == null ||
        deliveryDate == null ||
        timeSlot == null) {
      return null;
    }
    return DeliveryType(
      deliveryMethodId: deliveryMethod,
      deliveryMethodTitle: pickupPointName,
      deliveryDate: deliveryDate,
      timeSlot: timeSlot,
      websiteItems: websiteItems,
      deliveryCharges: deliveryCharges,
      subTotal: subTotal,
      coordinates: coordinates,
      pickupPointId: pickupPointId,
    );
  }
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
