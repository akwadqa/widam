import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/app_loading_dialog.dart';
import '../../../../common_widgets/banner/app_banner_dialog.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../cart/application/cart_service.dart';
import '../../../cart/presentation/cart_body/cart_controller.dart';
import '../../../cart/presentation/cart_item_added_dialog/go_to_cart_controller.dart';
import '../widgets/feast_icon.dart';
import '../widgets/feast_primary_button.dart';
import '../widgets/feast_sheet.dart';
import 'clear_cart_controller.dart';

/// Whether the product can be added now. A feast is ordered on its own, so
/// this offers to empty a cart that can't take it.
Future<bool> confirmCartAccepts(BuildContext context, WidgetRef ref,
    {required bool isFeast}) async {
  final cart = ref.read(cartControllerProvider).value;
  final isFeastCart = cart?.feast == 1;
  if (!isFeast && !isFeastCart) return true;
  if (getAllCartItems(cart?.cartContent).isEmpty) return true;
  final isCleared = await showFeastSheet<bool>(
      context: context, child: CartConflictSheet(isFeastCart: isFeastCart));
  return isCleared ?? false;
}

/// Returns `true` once the cart is empty.
class CartConflictSheet extends ConsumerWidget {
  const CartConflictSheet({super.key, required this.isFeastCart});

  /// Whether the feast is in the cart, not the product being added.
  final bool isFeastCart;

  void _goToCart(BuildContext context, WidgetRef ref) {
    ref.read(goToTabControllerProvider.notifier).goToCart();
    context.router.popUntilRoot();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      clearCartControllerProvider,
      (previous, next) => AppLoadingDialog.handleAction(
        context,
        previous,
        next,
        onError: (error, stackTrace) =>
            showAppBannerDialog(context, error.toString(), stackTrace),
        onSuccess: () => Navigator.of(context).pop(true),
      ),
    );
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        const Center(child: FeastKitchenAvatar(size: 56)),
        Column(
          spacing: 6,
          children: [
            Text(isFeastCart ? s.feastInCartTitle : s.otherItemsInCartTitle,
                textAlign: TextAlign.center,
                style:
                    AppTextStyles.heavy18.copyWith(color: AppColors.navyBlue)),
            Text(isFeastCart ? s.feastInCartText : s.otherItemsInCartText,
                textAlign: TextAlign.center,
                style: AppTextStyles.medium13
                    .copyWith(color: AppColors.slateGray, height: 1.6)),
          ],
        ),
        FeastPrimaryButton(
            title: s.goToTheCart, onPressed: () => _goToCart(context, ref)),
        SizedBox(
          height: FeastPrimaryButton.height,
          child: OutlinedButton(
            onPressed: ref.read(clearCartControllerProvider.notifier).clear,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.red,
              side: const BorderSide(color: AppColors.borderGray),
              shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(FeastPrimaryButton.radius)),
            ),
            child: Text(s.clearCartAndAdd, style: AppTextStyles.bold15),
          ),
        ),
      ],
    );
  }
}
