import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../utils/amount_format.dart';
import '../../../items/presentation/mubadara_item/utils/mubadara_item_details_x.dart';
import '../../../mubadara_pickup/domain/mubadara_pickup_summary.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_summary.dart';
import '../../../mubadara_pickup/presentation/widgets/mubadara_pickup_confirmation.dart';
import '../../domain/order/order.dart';
import '../../domain/order_delivery_summary.dart';
import 'widgets/order_confirmed_buttons.dart';
import 'widgets/order_confirmed_header.dart';
import 'widgets/order_details_card.dart';
import 'widgets/order_note_card.dart';
import 'widgets/split_orders_card.dart';

@RoutePage()
class OrderedSuccessfullyScreen extends StatelessWidget {
  const OrderedSuccessfullyScreen({
    super.key,
    required this.order,
    this.pun,
    this.pickupSummary,
    this.deliverySummary,
  });

  final Order order;
  final String? pun;

  /// Set for a Mubadara pickup order.
  final MubadaraPickupSummary? pickupSummary;

  /// Set when the order is delivered.
  final OrderDeliverySummary? deliverySummary;

  static const double _itemImageSize = 56;
  static const _gap = SizedBox(height: 20);

  /// The API joins the numbers with commas when the cart was split.
  List<String> get _orderIds => order.orderId
      .split(',')
      .map((id) => id.trim())
      .where((id) => id.isNotEmpty)
      .toList();

  List<OrderDetailsRow> _deliveryRows(S s) {
    final delivery = deliverySummary;
    if (delivery == null) return const [];
    final hasOneSlot = delivery.slots.length == 1;
    return [
      OrderDetailsRow(label: s.fulfilmentMethod, value: s.fulfilmentDelivery),
      if (delivery.address case final address?)
        OrderDetailsRow(label: s.deliveryAddressLabel, value: address),
      for (final (:title, :slot) in delivery.slots)
        OrderDetailsRow(
            label: hasOneSlot ? s.pickupSlotLabel : title, value: slot),
    ];
  }

  List<OrderDetailsRow> _amountRows(S s) {
    String price(num amount) => formatPrice(amount, order.currency, s);
    final slaughterFees = order.websiteItems.fold<double>(
        0, (sum, item) => sum + item.slaughterFee * (item.qtyInCart ?? 0));
    final feastCharges = order.websiteItems.fold<double>(
        0, (sum, item) => sum + (item.feastCharge ?? 0) * (item.qtyInCart ?? 0));
    return [
      OrderDetailsRow(
          label: s.subTotal,
          value: price(order.subTotal - slaughterFees - feastCharges)),
      if (feastCharges > 0)
        OrderDetailsRow(
            label: s.feastOptionsTotal, value: price(feastCharges)),
      if (slaughterFees > 0)
        OrderDetailsRow(
            label: s.slaughterAndCuttingFees, value: price(slaughterFees)),
      OrderDetailsRow(
          label: s.deliveryFee, value: price(order.deliveryCharges)),
      OrderDetailsRow(label: s.total, value: price(order.grandTotal)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final orderIds = _orderIds;
    final pickup = pickupSummary;
    final delivery = deliverySummary;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 26, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OrderConfirmedHeader(orderIds: orderIds, pun: pun),
                    _gap,
                    if (orderIds.length > 1) ...[
                      SplitOrdersCard(orderIds: orderIds),
                      _gap,
                    ],
                    if (pickup != null) ...[
                      MubadaraPickupConfirmation(summary: pickup),
                      _gap,
                    ],
                    OrderDetailsCard(
                      title: delivery != null
                          ? s.deliveryDetailsTitle
                          : s.orderSummary,
                      isMubadara: delivery?.isMubadara ?? false,
                      rows: [..._deliveryRows(s), ..._amountRows(s)],
                    ),
                    if (delivery != null) ...[
                      _gap,
                      // TODO: Adjust this text once the backend sends the
                      // "out for delivery" message it promises.
                      OrderNoteCard(
                        icon: Icons.local_shipping_outlined,
                        iconColor: AppColors.vividCerulean,
                        text: s.orderConfirmedDeliveryNote,
                        textColor: AppColors.navyBlue,
                        color: AppColors.frostBlue,
                        borderColor: AppColors.powderBlue,
                      ),
                    ],
                    _gap,
                    for (final item in order.websiteItems) ...[
                      MubadaraCheckoutReviewItem(
                        item: item,
                        currency: order.currency,
                        isMubadara: false,
                        imageSize: _itemImageSize,
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const OrderConfirmedButtons(),
        ],
      ),
    );
  }
}
