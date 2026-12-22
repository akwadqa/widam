import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';

/// Tells that the cart became several orders, and lists their numbers.
class SplitOrdersCard extends StatelessWidget {
  const SplitOrdersCard({super.key, required this.orderIds});

  final List<String> orderIds;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return MubadaraCheckoutCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.splitOrdersTitle(orderIds.length),
              style: AppTextStyles.bold14.copyWith(color: AppColors.navyBlue)),
          const SizedBox(height: 3),
          Text(s.splitOrdersText,
              style:
                  AppTextStyles.medium12.copyWith(color: AppColors.slateGray)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final id in orderIds)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.iceBlue,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Text(id,
                      textDirection: TextDirection.ltr,
                      style: AppTextStyles.bold12
                          .copyWith(color: AppColors.navyBlue)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
