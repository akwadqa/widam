import '../../cart/domain/cart/cart.dart';
import '../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
import '../../cart/domain/cart/pickup/pickup.dart';

/// What the confirmation screen shows of a pickup order: taken from the cart
/// just before the order is placed, since the placed order doesn't carry it.
class MubadaraPickupSummary {
  const MubadaraPickupSummary({
    required this.pickupPointName,
    required this.dateFormatted,
    required this.timeFormatted,
    required this.collector,
  });

  final String? pickupPointName;
  final String? dateFormatted;
  final String? timeFormatted;
  final FulfilmentCollector? collector;

  /// `null` unless [cart] is a Mubadara cart in pickup mode.
  static MubadaraPickupSummary? fromCart(Cart cart) {
    final fulfilment = cart.fulfilment;
    if (fulfilment == null || !fulfilment.isPickup) return null;
    final content = cart.cartContent;
    final group = content is List<Pickup> ? content.firstOrNull : null;
    return MubadaraPickupSummary(
      pickupPointName: group?.pickupPointName,
      dateFormatted: group?.deliveryDate?.dateFormatted,
      timeFormatted: group?.timeSlot?.timeFormatted,
      collector: fulfilment.collector,
    );
  }
}
