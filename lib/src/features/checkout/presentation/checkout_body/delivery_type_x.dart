import '../../../cart/domain/cart/cart.dart';
import '../../../cart/domain/cart/cart_content.dart';
import '../../../cart/domain/cart/delivery_type.dart';

extension DeliveryTypeX on DeliveryType {
  bool get isPickup => deliveryMethodTitle.toLowerCase().contains('pickup');

  bool get isExpress => deliveryMethodTitle.toLowerCase().contains('express');

  bool get isUdhiya => websiteItems.firstOrNull?.isUdhiyaItem == 1;

  bool get isFeast => websiteItems.any((item) => item.feast != null);

  /// The point to send along with a new slot, if the group has one.
  String? get slotPickupPointId => isPickup || isUdhiya ? pickupPointId : null;
}

/// Whether a scheduled delivery of [cart] still has no date or slot.
bool isDeliverySlotMissing(Cart cart) {
  final content = cart.cartContent;
  if (content is! CartContent) return false;
  return [
    content.normalDelivery,
    content.preOrderDelivery,
    content.feastDelivery,
  ].nonNulls.any((type) =>
      !type.isExpress && (type.deliveryDate == null || type.timeSlot == null));
}
