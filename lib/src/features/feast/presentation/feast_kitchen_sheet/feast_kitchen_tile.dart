import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/amount_format.dart';
import '../../domain/feast_kitchen_x.dart';
import '../../domain/feast_options.dart';
import '../widgets/feast_icon.dart';

class FeastKitchenTile extends StatelessWidget {
  const FeastKitchenTile({
    super.key,
    required this.kitchen,
    required this.basePrice,
    required this.currency,
    required this.onTap,
  });

  final FeastKitchen kitchen;
  final double basePrice;
  final String currency;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final dishes = kitchen.dishes;
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderGray),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            spacing: 12,
            children: [
              const FeastKitchenAvatar(size: 48),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(kitchen.kitchenTitle,
                        style: AppTextStyles.bold15
                            .copyWith(color: AppColors.navyBlue)),
                    if (dishes.isNotEmpty)
                      Text(dishes.join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.medium11
                              .copyWith(color: AppColors.slateGray)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(s.priceFrom,
                      style: AppTextStyles.medium11
                          .copyWith(color: AppColors.slateGray)),
                  Text(
                      formatShortPrice(
                          basePrice + kitchen.lowestCharge, currency, s),
                      style: AppTextStyles.heavy15
                          .copyWith(color: AppColors.navyBlue)),
                ],
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  size: 16, color: AppColors.navyBlue),
            ],
          ),
        ),
      ),
    );
  }
}
