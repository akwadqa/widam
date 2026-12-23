import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/amount_format.dart';
import '../../../../checkout/presentation/checkout_body/order_summary_container.dart';
import '../../../../sales_orders/domain/sales_order/sales_order.dart';

/// The base price, the options, the delivery fee and the total.
class FeastOrderAmounts extends StatelessWidget {
  const FeastOrderAmounts({super.key, required this.order});

  final SalesOrder order;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final feastCharges = order.feastCharges ?? 0;
    final deliveryCharges = order.deliveryCharges
        .fold<double>(0, (sum, charge) => sum + charge.deliveryCharges);
    final total = order.total ?? order.grandTotal - deliveryCharges;
    String price(num amount) => formatPrice(amount, order.currency, s);
    return OrderSummaryContainer(
      lines: [
        OrderSummaryLine(
            label: s.feastBasePrice, value: price(total - feastCharges)),
        OrderSummaryLine(
            label: s.feastOptionsTotal, value: price(feastCharges)),
        OrderSummaryLine(label: s.deliveryFee, value: price(deliveryCharges)),
      ],
      total: price(order.grandTotal),
    );
  }
}
