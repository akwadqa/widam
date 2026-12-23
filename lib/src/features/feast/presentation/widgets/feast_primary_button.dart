import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// The full-width navy button of the feast pages.
class FeastPrimaryButton extends StatelessWidget {
  const FeastPrimaryButton(
      {super.key, required this.title, required this.onPressed});

  final String title;
  final VoidCallback? onPressed;

  static const double height = 50;
  static const double radius = 10;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.navyBlue,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.borderGray,
          disabledForegroundColor: AppColors.stoneGray,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius)),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(title, style: AppTextStyles.bold16),
        ),
      ),
    );
  }
}
