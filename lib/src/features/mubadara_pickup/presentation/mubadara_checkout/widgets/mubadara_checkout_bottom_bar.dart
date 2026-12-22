import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/application/cart_service.dart';
import '../../../../cart/domain/cart/cart.dart';
import '../../../../cart/domain/cart/fulfilment/fulfilment.dart';
import '../../../../checkout/presentation/checkout_body/checkout_button.dart';
import '../mubadara_checkout_controller.dart';

/// The first thing the cart still needs before the order can be placed, or
/// `null` when it is ready.
String? mubadaraCheckoutMissingMessage(Cart cart, S s) {
  final fulfilment = cart.fulfilment;
  if (fulfilment != null && fulfilment.isPickup) {
    final missing = fulfilment.missingFields.firstOrNull;
    if (missing != null) return _missingMessage(missing, s);
    if (fulfilment.rowsMissingQid.isNotEmpty) return s.missingLineQid;
    if (!fulfilment.isReadyForCheckout) return s.missingPickupPoint;
  } else {
    if (cart.shippingAddressDetails == null) return s.missingDeliveryAddress;
    final hasMissingSlot = getAllDeliveryTypes(cart.cartContent).any(
        (deliveryType) =>
            deliveryType.deliveryDate == null || deliveryType.timeSlot == null);
    if (hasMissingSlot) return s.missingDeliverySlot;
    if (fulfilment != null && fulfilment.rowsMissingQid.isNotEmpty) {
      return s.missingLineQid;
    }
  }
  if (cart.paymentMethod == null) return s.missingPaymentMethod;
  return null;
}

String _missingMessage(FulfilmentMissing missing, S s) => switch (missing) {
      FulfilmentMissing.pickupPoint => s.missingPickupPoint,
      FulfilmentMissing.timeSlot => s.missingPickupSlot,
      FulfilmentMissing.collector => s.missingCollector,
      FulfilmentMissing.collectorDetails => s.missingCollectorDetails,
      FulfilmentMissing.lineQid => s.missingLineQid,
    };

/// Total, item count, what is still missing, and the place-order button.
class MubadaraCheckoutBottomBar extends ConsumerWidget {
  const MubadaraCheckoutBottomBar({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final missingMessage = mubadaraCheckoutMissingMessage(cart, S.of(context));
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyBlue.withValues(alpha: 0.1),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (missingMessage != null) ...[
                _MissingHint(message: missingMessage),
                const SizedBox(height: 10),
              ],
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${S.of(context).total} · ${cart.totalQty.toInt()} ${S.of(context).items}',
                        style: AppTextStyles.medium11
                            .copyWith(color: AppColors.slateGray),
                      ),
                      Text(
                        '${cart.grandTotal.toStringAsFixed(2)} ${cart.currency}',
                        style: AppTextStyles.heavy19
                            .copyWith(color: AppColors.navyBlue),
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: CheckoutButton(
                      cart: cart,
                      canPlaceOrder: missingMessage == null,
                      onOrderError: (_) => ref
                          .read(mubadaraCheckoutControllerProvider.notifier)
                          .refreshAfterOrderError(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MissingHint extends StatelessWidget {
  const _MissingHint({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 28),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lightRose,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 13, color: AppColors.crimson),
          const SizedBox(width: 6),
          Flexible(
            child: Text(message,
                style: AppTextStyles.bold12.copyWith(color: AppColors.crimson)),
          ),
        ],
      ),
    );
  }
}
