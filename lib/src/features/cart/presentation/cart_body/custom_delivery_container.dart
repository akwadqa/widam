import 'package:flutter/material.dart';

import '../../../../utils/date_label.dart';
import '../../../../../generated/l10n.dart';
import '../../../../utils/amount_format.dart';
import '../../domain/cart/delivery_type.dart';
import '../items_container/items_container.dart';
import 'cart_item/cart_item.dart';
import 'widgets/cart_slot_line.dart';

class CustomDeliveryContainer extends StatelessWidget {
  const CustomDeliveryContainer({
    super.key,
    required this.deliveryType,
    required this.currency,
    required this.total,
    this.isOnlyGroup = false,
    this.timeSlotWidget,
    this.title,
    this.header,
  });

  final DeliveryType deliveryType;
  final String currency;
  final double total;

  /// Whether the cart has no other group, so its title and subtotal would
  /// only repeat the page.
  final bool isOnlyGroup;
  final Widget? timeSlotWidget;
  final String? title;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return ItemsContainer(
      header: header,
      hasDetails: !isOnlyGroup,
      title: title ?? deliveryType.deliveryMethodTitle,
      timeSlotWidget: timeSlotWidget ?? _slotLine(s),
      content: CartItemsList(items: deliveryType.websiteItems),
      subTotal: formatPrice(total, currency, s),
      itemsCount: deliveryType.websiteItems.length,
    );
  }

  Widget? _slotLine(S s) {
    final date = deliveryType.deliveryDate;
    final slot = deliveryType.timeSlot;
    if (date == null || slot == null) return null;
    final label = s.earliestDelivery.replaceAll('\n', ' ');
    return CartSlotLine(
        text: '$label: ${shortMonthLabel(date.dateFormatted)}، ${slot.timeFormatted}');
  }
}
