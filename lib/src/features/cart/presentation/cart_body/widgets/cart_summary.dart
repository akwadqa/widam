import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../utils/amount_format.dart';
import '../../../../checkout/presentation/checkout_body/order_summary_container.dart';
import '../../../domain/cart/cart.dart';
import '../../utils/cart_amounts.dart';

class CartSummary extends StatelessWidget {
  const CartSummary({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    String price(num amount) => formatPrice(amount, cart.currency, s);
    return OrderSummaryContainer(
      lines: [
        OrderSummaryLine(
            label: s.productsTotal, value: price(cart.productsTotal)),
        if (cart.slaughterFees > 0)
          OrderSummaryLine(
              label: s.slaughterAndCuttingFees,
              value: price(cart.slaughterFees)),
        if (cart.totalFeastCharges case final charges? when charges > 0)
          OrderSummaryLine(
              label: s.feastOptionsTotal, value: price(charges)),
        OrderSummaryLine(label: s.deliveryOrPickup, value: s.decidedAtCheckout),
      ],
      total: price(cart.total),
    );
  }
}
