import '../../../utils/date_label.dart';
import '../../cart/domain/cart/cart.dart';
import '../../cart/domain/cart/cart_content.dart';

/// What the confirmation screen shows of a delivery order: taken from the cart
/// just before the order is placed, since the placed order doesn't carry it.
class OrderDeliverySummary {
  const OrderDeliverySummary({
    required this.isMubadara,
    required this.address,
    required this.slots,
  });

  final bool isMubadara;

  /// For example "Home · 74، 904، Qatar".
  final String? address;

  /// The date and time of each delivery of the order, with its title.
  final List<({String title, String slot})> slots;

  /// `null` when nothing in [cart] is delivered.
  static OrderDeliverySummary? fromCart(Cart cart) {
    final content = cart.cartContent;
    if (content is! CartContent || (cart.fulfilment?.isPickup ?? false)) {
      return null;
    }
    final groups = [
      content.normalDelivery,
      content.expressDelivery,
      content.preOrderDelivery,
      content.feastDelivery,
    ].nonNulls;
    if (groups.isEmpty) return null;
    final address = cart.shippingAddressDetails;
    final addressLine = [
      address?.buildingNo,
      address?.streetNo,
      address?.country.countryName,
    ].nonNulls.where((part) => part.isNotEmpty).join('، ');
    // Each part is isolated, so an English title keeps its place in Arabic.
    final fullAddress = [address?.addressTitle, addressLine]
        .nonNulls
        .where((part) => part.isNotEmpty)
        .map((part) => '\u2068$part\u2069')
        .join(' · ');
    return OrderDeliverySummary(
      isMubadara: cart.mubadara == 1,
      address: fullAddress.isEmpty ? null : fullAddress,
      slots: [
        for (final group in groups)
          if ([
            if (group.deliveryDate case final date?)
              shortMonthLabel(date.dateFormatted),
            group.timeSlot?.timeFormatted,
          ].nonNulls.join(' · ')
              case final slot when slot.isNotEmpty)
            (title: group.deliveryMethodTitle, slot: slot),
      ],
    );
  }
}
