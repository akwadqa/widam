import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../domain/item_specification/item_specification.dart';

/// The item's specifications (weight, origin...) as small tiles, two per row.
class MubadaraItemFacts extends StatelessWidget {
  const MubadaraItemFacts({super.key, required this.specifications});

  final List<ItemSpecification> specifications;

  static const double _gap = 8;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: _gap,
      children: [
        for (var i = 0; i < specifications.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: _gap,
              children: [
                for (final specification in specifications.skip(i).take(2))
                  Expanded(child: _FactTile(specification: specification)),
              ],
            ),
          ),
      ],
    );
  }
}

class _FactTile extends StatelessWidget {
  const _FactTile({required this.specification});

  final ItemSpecification specification;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.snowBlue,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.solitudeBlue),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3,
        children: [
          Text(specification.label,
              textAlign: TextAlign.center,
              style:
                  AppTextStyles.medium11.copyWith(color: AppColors.slateGray)),
          Text(specification.description,
              textAlign: TextAlign.center,
              style: AppTextStyles.bold13.copyWith(color: AppColors.navyBlue)),
        ],
      ),
    );
  }
}
