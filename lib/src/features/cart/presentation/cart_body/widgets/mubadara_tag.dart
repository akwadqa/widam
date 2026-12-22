import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// Marks a line of a Mubadara order.
class MubadaraTag extends StatelessWidget {
  const MubadaraTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.navyBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(S.of(context).mubadaraTag,
            style: AppTextStyles.bold10.copyWith(color: Colors.white)),
      ),
    );
  }
}
