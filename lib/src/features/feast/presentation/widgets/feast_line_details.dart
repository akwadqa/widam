import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../domain/feast_line.dart';

/// The kitchen and the chosen options, one per line.
class FeastLineDetails extends StatelessWidget {
  const FeastLineDetails({super.key, required this.feast});

  final FeastLine feast;

  @override
  Widget build(BuildContext context) {
    final kitchen = feast.kitchenTitle;
    final lines = [
      if (kitchen != null) '${S.of(context).feastKitchen}: $kitchen',
      for (final option in feast.options)
        [option.optionTitle, option.valueTitle ?? option.value]
            .nonNulls
            .join(': '),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        for (final line in lines)
          Text(line,
              style:
                  AppTextStyles.medium12.copyWith(color: AppColors.slateGray)),
      ],
    );
  }
}
