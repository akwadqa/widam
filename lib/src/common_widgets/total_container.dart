import 'package:flutter/material.dart';

import '../../generated/l10n.dart';
import '../features/cart/domain/cart/cart.dart';
import '../features/mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_bottom_bar.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/amount_format.dart';

/// The bottom bar of the cart and checkout pages: item count, total and
/// [button].
class TotalContainer extends StatelessWidget {
  const TotalContainer({
    super.key,
    required this.cart,
    required this.button,
    required this.orderTotal,
    this.missingMessage,
    this.header,
  });

  final Cart cart;
  final Widget button;
  final double orderTotal;

  /// What the order still needs, shown as a red hint.
  final String? missingMessage;

  /// Shown above the total, e.g. the minimum order progress.
  final Widget? header;

  /// How much of the screen width the total may take from the button.
  static const double _maxTotalWidth = 0.42;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final header = this.header;
    final count = cart.totalQty.toInt();
    return MubadaraBottomBarContainer(
      missingMessage: missingMessage,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (header != null) ...[header, const SizedBox(height: 12)],
          Row(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                    maxWidth:
                        MediaQuery.sizeOf(context).width * _maxTotalWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${s.total} · $count ${count == 1 ? s.item : s.items}',
                      style: AppTextStyles.medium11
                          .copyWith(color: AppColors.slateGray),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        formatPrice(orderTotal, cart.currency, s),
                        style: AppTextStyles.heavy19
                            .copyWith(color: AppColors.navyBlue),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(child: button),
            ],
          ),
        ],
      ),
    );
  }
}
