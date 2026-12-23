import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/features/feast/presentation/feast_order_details/feast_order_details_body.dart';
import 'package:widam/src/features/sales_orders/domain/sales_order/sales_order.dart';
import 'package:widam/src/features/sales_orders/presentaion/sales_order_item/sales_order_item.dart';

@RoutePage()
class SalesOrderDetailsScreen extends StatelessWidget {
  const SalesOrderDetailsScreen(
      {super.key,
      required this.salesOrder,
      required this.statuses,
      this.canReorder = true});
  final SalesOrder salesOrder;
  final List<String> statuses;

  /// Only for a feast order, whose page has its own reorder button.
  final bool canReorder;
  @override
  Widget build(BuildContext context) {
    if (salesOrder.isFeast == 1) {
      return Scaffold(
        body: FeastOrderDetailsBody(order: salesOrder, canReorder: canReorder),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).salesOrderDetails),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SalesOrderItem(
            salesOrder: salesOrder,
            statuses: statuses,
            salesOrderType: SalesOrderType.open),
      ),
    );
  }
}
