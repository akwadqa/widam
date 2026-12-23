import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import 'feast_icon.dart';

/// Marks a product that is sold as a feast.
class FeastTag extends StatelessWidget {
  const FeastTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.orange,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          const FeastIcon(size: 12, color: Colors.white),
          Text(S.of(context).feastTag,
              style: AppTextStyles.bold11.copyWith(color: Colors.white)),
        ],
      ),
    );
  }
}
