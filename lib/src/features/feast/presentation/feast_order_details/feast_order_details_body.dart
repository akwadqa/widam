import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../sales_orders/domain/sales_order/item.dart';
import '../../../sales_orders/domain/sales_order/sales_order.dart';
import '../widgets/feast_line_card.dart';
import '../widgets/feast_page_header.dart';
import 'widgets/feast_order_amounts.dart';
import 'widgets/feast_order_reorder_bar.dart';
import 'widgets/feast_order_status.dart';

/// A placed feast order: its status, the feast and what it cost.
class FeastOrderDetailsBody extends StatelessWidget {
  const FeastOrderDetailsBody(
      {super.key, required this.order, required this.canReorder});

  final SalesOrder order;
  final bool canReorder;

  double _lineTotal(Item item) =>
      ((item.rate ?? 0) + (item.feastCharge ?? 0)) * item.quantity;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.porcelainBlue,
      child: Column(
        children: [
          FeastPageHeader(
            title: S.of(context).feastOrderNumber(order.salesOrderId),
            subtitle: '${order.salesOrderDate} · ${order.time}',
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FeastOrderStatus(status: order.status),
                ),
                const SizedBox(height: 14),
                for (final item in order.items)
                  if (item.feast case final feast?) ...[
                    FeastLineCard(
                      name: item.websiteItemName ?? '',
                      imageUrl: item.imageView,
                      quantity: item.quantity.toInt(),
                      total: _lineTotal(item),
                      currency: order.currency,
                      feast: feast,
                    ),
                    const SizedBox(height: 14),
                  ],
                FeastOrderAmounts(order: order),
              ],
            ),
          ),
          if (canReorder) FeastOrderReorderBar(orderId: order.salesOrderId),
        ],
      ),
    );
  }
}
