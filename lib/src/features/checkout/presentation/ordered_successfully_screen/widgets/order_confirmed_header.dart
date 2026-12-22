import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// The green check, the title and the order number.
class OrderConfirmedHeader extends StatelessWidget {
  const OrderConfirmedHeader({super.key, required this.orderIds, this.pun});

  /// More than one when the cart was split into several orders.
  final List<String> orderIds;

  /// The reference of an online payment.
  final String? pun;

  static const double _circleSize = 72;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final pun = this.pun;
    return Column(
      children: [
        Container(
          width: _circleSize,
          height: _circleSize,
          decoration: const BoxDecoration(
              color: AppColors.honeydew, shape: BoxShape.circle),
          child: const Icon(Icons.check_rounded,
              size: 38, color: AppColors.forestGreen),
        ),
        const SizedBox(height: 10),
        Text(s.orderConfirmed,
            textAlign: TextAlign.center,
            style: AppTextStyles.heavy22.copyWith(color: AppColors.navyBlue)),
        if (orderIds.length == 1) ...[
          const SizedBox(height: 10),
          Text.rich(
            TextSpan(
              text: '${s.orderNumber} ',
              children: [
                TextSpan(
                  // Isolated left-to-right, so Arabic text doesn't reorder it.
                  text: '\u2066${orderIds.first}\u2069',
                  style:
                      AppTextStyles.bold14.copyWith(color: AppColors.navyBlue),
                ),
              ],
            ),
            style: AppTextStyles.medium14.copyWith(color: AppColors.slateGray),
          ),
        ],
        if (pun != null) ...[
          const SizedBox(height: 4),
          Text('pun: $pun',
              textDirection: TextDirection.ltr,
              style:
                  AppTextStyles.medium12.copyWith(color: AppColors.slateGray)),
        ],
      ],
    );
  }
}
