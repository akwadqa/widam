import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/forward_submit_button.dart';
import '../../../../../routing/app_router.gr.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/presentation/cart_item_added_dialog/go_to_cart_controller.dart';

/// "Track order" and "Back to home", pinned at the bottom.
class OrderConfirmedButtons extends ConsumerWidget {
  const OrderConfirmedButtons({super.key});

  /// Tab of `SalesOrdersScreen` that lists the open orders.
  static const int _openOrdersTabIndex = 1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ForwardSubmitButton(
              title: s.trackOrder,
              hasArrow: false,
              onPressed: () => context.pushRoute(
                  SalesOrdersScreen(initialIndex: _openOrdersTabIndex)),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.navyBlue,
                  side: const BorderSide(color: AppColors.navyBlue, width: 1.5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  ref.read(goToTabControllerProvider.notifier).goToHome();
                  context.router.popUntilRoot();
                },
                child: Text(s.backToHome, style: AppTextStyles.bold16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
