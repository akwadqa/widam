import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/utils.dart';
import '../../../cart/application/cart_service.dart';
import '../../../coupons/presentaion/coupon_code_selector/coupon_code_selector.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';

/// Applies a coupon, or shows the applied one with a button to remove it.
class CheckoutCoupon extends ConsumerWidget {
  const CheckoutCoupon({super.key, required this.couponCode});

  final String? couponCode;

  Future<void> _selectCoupon(BuildContext context, WidgetRef ref) async {
    final cartUpdater = ref.read(updateCartProvider.notifier);
    final couponCodeId = await showAdaptiveModalBottomSheet<String?>(
      context: context,
      builder: (_) => const CouponCodeSelector(),
    );
    if (couponCodeId != null) {
      await cartUpdater.updateCart(couponCode: couponCodeId);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final couponCode = this.couponCode;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: couponCode == null ? () => _selectCoupon(context, ref) : null,
      child: MubadaraCheckoutCard(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Assets.icons.discountIcon.svg(),
            const SizedBox(width: 10),
            Expanded(
              child: Text(couponCode ?? S.of(context).applyCoupon,
                  style:
                      AppTextStyles.bold14.copyWith(color: AppColors.navyBlue)),
            ),
            if (couponCode != null)
              InkWell(
                customBorder: const CircleBorder(),
                onTap: () => ref
                    .read(updateCartProvider.notifier)
                    .updateCart(couponCode: ''),
                child: const CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.lightRose,
                  child: Icon(Icons.close, color: AppColors.crimson, size: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
