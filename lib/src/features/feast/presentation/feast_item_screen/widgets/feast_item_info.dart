import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/amount_format.dart';
import '../../../../items/domain/item_details/item_details.dart';
import '../../../domain/feast_options.dart';
import '../../widgets/feast_icon.dart';

/// The kitchen, the lamb's name and its base price.
class FeastItemInfo extends StatelessWidget {
  const FeastItemInfo({
    super.key,
    required this.item,
    required this.kitchen,
    required this.onChangeKitchen,
  });

  final ItemDetails item;

  /// `null` until a kitchen is chosen.
  final FeastKitchen? kitchen;
  final VoidCallback onChangeKitchen;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        _KitchenRow(kitchen: kitchen, onChange: onChangeKitchen),
        Text(item.websiteItemName.trim(),
            style: AppTextStyles.bold19
                .copyWith(color: AppColors.navyBlue, height: 1.35)),
        Text.rich(
          TextSpan(
            text: formatPrice(
                item.price.discountedPrice, item.price.currency, s),
            style: AppTextStyles.heavy20.copyWith(color: AppColors.navyBlue),
            children: [
              TextSpan(
                text: '  ${s.feastBasePrice}',
                style:
                    AppTextStyles.medium12.copyWith(color: AppColors.slateGray),
              ),
            ],
          ),
        ),
        Text(s.feastOptionsHint,
            style: AppTextStyles.medium12
                .copyWith(color: AppColors.slateGray, height: 1.5)),
      ],
    );
  }
}

class _KitchenRow extends StatelessWidget {
  const _KitchenRow({required this.kitchen, required this.onChange});

  final FeastKitchen? kitchen;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final kitchen = this.kitchen;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onChange,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            const FeastKitchenAvatar(size: 26),
            if (kitchen != null)
              Flexible(
                child: Text(kitchen.kitchenTitle,
                    style: AppTextStyles.bold13
                        .copyWith(color: AppColors.navyBlue)),
              ),
            Text(kitchen != null ? s.change : s.chooseKitchen,
                style: AppTextStyles.bold12
                    .copyWith(color: AppColors.vividCerulean)),
          ],
        ),
      ),
    );
  }
}
