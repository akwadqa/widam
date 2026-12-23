import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_loading_dialog.dart';
import '../../../../../common_widgets/banner/app_banner_dialog.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/application/cart_service.dart';
import '../../../../cart/presentation/cart_item_added_dialog/go_to_cart_controller.dart';
import '../../../../sales_orders/presentaion/reorder_button/reorder_controller.dart';
import '../../cart_conflict_sheet/cart_conflict_sheet.dart';
import '../../widgets/feast_bottom_bar_container.dart';
import '../../widgets/feast_primary_button.dart';

/// Puts the same feast in the cart again, at today's prices.
class FeastOrderReorderBar extends ConsumerWidget {
  const FeastOrderReorderBar({super.key, required this.orderId});

  final String orderId;

  Future<void> _onReorder(BuildContext context, WidgetRef ref) async {
    if (!await confirmCartAccepts(context, ref, isFeast: true)) return;
    if (!context.mounted) return;
    await ref
        .read(reorderControllerProvider.notifier)
        .reorder(salesOrderId: orderId);
  }

  void _onReordered(BuildContext context, WidgetRef ref) {
    final cart = ref.read(reorderControllerProvider).value;
    if (cart == null) return;
    ref.read(updateCartProvider.notifier).setCart(cart);
    ref.read(goToTabControllerProvider.notifier).goToCart();
    context.router.popUntilRoot();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      reorderControllerProvider,
      (previous, next) => AppLoadingDialog.handleAction(
        context,
        previous,
        next,
        onError: (error, stackTrace) =>
            showAppBannerDialog(context, error.toString(), stackTrace),
        onSuccess: () => _onReordered(context, ref),
      ),
    );
    final s = S.of(context);
    return FeastBottomBarContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          FeastPrimaryButton(
              title: s.reorder, onPressed: () => _onReorder(context, ref)),
          Text(s.feastReorderHint,
              textAlign: TextAlign.center,
              style:
                  AppTextStyles.medium11.copyWith(color: AppColors.slateGray)),
        ],
      ),
    );
  }
}
