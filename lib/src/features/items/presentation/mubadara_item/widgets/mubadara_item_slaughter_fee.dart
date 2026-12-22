import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';
import '../../../domain/item_details/item_details.dart';
import '../utils/mubadara_item_details_x.dart';
import 'mubadara_item_check_badge.dart';

/// The mandatory slaughter fee. It is always selected.
class MubadaraItemSlaughterFee extends StatelessWidget {
  const MubadaraItemSlaughterFee({super.key, required this.item});

  final ItemDetails item;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return MubadaraCheckoutSection(
      title: item.slaughterFeeTitle(s),
      isRequired: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: AppColors.snowBlue,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.navyBlue, width: 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MubadaraItemCheckBadge(size: 20),
                const SizedBox(width: 8),
                Text(
                  '${formatMubadaraAmount(item.slaughterFee)} ${item.currencyLabel(s)}',
                  style:
                      AppTextStyles.bold15.copyWith(color: AppColors.navyBlue),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(s.slaughterFeeHint,
              style:
                  AppTextStyles.medium12.copyWith(color: AppColors.slateGray)),
        ],
      ),
    );
  }
}
