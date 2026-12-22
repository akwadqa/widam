import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// An offer to change how the order is delivered, with its action.
class SwitchContainer extends StatelessWidget {
  const SwitchContainer(
      {super.key,
      required this.title,
      required this.description,
      required this.onPressed});

  final String title;
  final String description;

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.amberTint,
      ),
      padding: const EdgeInsetsDirectional.only(start: 14, end: 4),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(description,
                  style: AppTextStyles.medium12
                      .copyWith(color: AppColors.navyBlue)),
            ),
          ),
          TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(foregroundColor: AppColors.burntOrange),
            child: Text(title, style: AppTextStyles.bold13),
          ),
        ],
      ),
    );
  }
}
