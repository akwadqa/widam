import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_step_progress_indicator.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/amount_format.dart';
import '../../../domain/cart/cart.dart';

/// How far the cart is from the minimum order amount.
class CartMinimumOrder extends StatelessWidget {
  const CartMinimumOrder({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final minimum = cart.orderTotal.minimumOrderAmount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppStepProgressIndicator(
          size: 4,
          totalSteps: minimum.toInt(),
          currentStep: (minimum - cart.orderTotal.remainderAmount).toInt(),
        ),
        const SizedBox(height: 6),
        Text(
          '${s.minimumOrderAmount} ${formatPrice(minimum, cart.currency, s)}',
          style: AppTextStyles.bold12.copyWith(color: AppColors.crimson),
        ),
      ],
    );
  }
}
