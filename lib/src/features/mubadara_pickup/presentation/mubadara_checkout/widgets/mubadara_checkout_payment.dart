import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../cart/domain/cart/cart.dart';
import '../../../../checkout/presentation/checkout_body/saved_card_switch.dart';
import '../../../../payment_methods/presentation/payment_method_selector/payment_method_selector.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_section.dart';

/// The payment method of the cart. Pickup orders are paid online, so the
/// selector only lists online methods for Mubadara carts.
class MubadaraCheckoutPayment extends ConsumerWidget {
  const MubadaraCheckoutPayment(
      {super.key, required this.cart, this.onChangeMethod});

  final Cart cart;

  /// Replaces the Mubadara method selector, e.g. on the ordinary checkout.
  final VoidCallback? onChangeMethod;

  static const String _cyberSourceSettings =
      'CyberSource Secure Acceptance Settings';
  static const double _iconBoxSize = 40;
  static const int _cardDigitsShown = 4;

  Future<void> _showSelector(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    final paymentData =
        await showAdaptiveModalBottomSheet<(bool, String, String?)?>(
      context: context,
      builder: (_) => PaymentMethodSelector(
        // Pickup also lists cash while the online-only rule is suspended for
        // testing. Restore `isMubadara: true` before release.
        // isMubadara: true,
        isMubadara: !(cart.fulfilment?.isPickup ?? false),
        selectedPaymentMethodId: cart.paymentMethod?.paymentMethodId,
        selectedPaymentTokenId: cart.savedCard?.paymentTokenId,
        hasMoreDeliveryMethods: false,
      ),
    );
    if (paymentData == null) return;
    await controller.setPaymentMethod(
      useWalletBalance: paymentData.$1,
      paymentMethodId: paymentData.$2,
      paymentTokenId: paymentData.$3,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final changeMethod = onChangeMethod ?? () => _showSelector(context, ref);
    final paymentMethod = cart.paymentMethod;
    final savedCard = cart.savedCard;
    final icon = savedCard?.icon ?? paymentMethod?.icon;
    final cardNumber = savedCard?.cardNumber;
    final label = cardNumber != null && cardNumber.length >= _cardDigitsShown
        ? '${S.of(context).cardEndingIn} ${cardNumber.substring(cardNumber.length - _cardDigitsShown)}'
        : paymentMethod?.title ?? S.of(context).addAPaymentMethod;
    // Suspended with the online-only rule above.
    // final isFulfilmentPickup = cart.fulfilment?.isPickup ?? false;
    return MubadaraCheckoutSection(
      title: S.of(context).paymentMethod,
      // subtitle: isFulfilmentPickup ? S.of(context).pickupPaidOnline : null,
      isRequired: paymentMethod == null,
      trailing: paymentMethod != null
          ? MubadaraCheckoutPillButton(
              label: S.of(context).change,
              onPressed: changeMethod,
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: paymentMethod != null ? AppColors.snowBlue : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: paymentMethod != null
                    ? AppColors.navyBlue
                    : AppColors.borderGray,
                width: paymentMethod != null ? 2 : 1,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: changeMethod,
              child: SizedBox(
                height: 64,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      Container(
                        width: _iconBoxSize,
                        height: _iconBoxSize,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.iceBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: icon != null
                            ? AppCachedNetworkImage(
                                imageUrl: icon, fit: BoxFit.contain)
                            : const Icon(Icons.credit_card,
                                color: AppColors.navyBlue),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(label,
                            style: AppTextStyles.bold14
                                .copyWith(color: AppColors.navyBlue)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (paymentMethod?.gatewaySettings == _cyberSourceSettings &&
              savedCard == null) ...[
            const SizedBox(height: 10),
            const SavedCardSwitch(),
          ],
        ],
      ),
    );
  }
}
