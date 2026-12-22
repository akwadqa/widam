import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// When a group of the order arrives or can be collected.
class CartSlotLine extends StatelessWidget {
  const CartSlotLine({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.schedule, size: 16, color: AppColors.slateGray),
        const SizedBox(width: 6),
        Expanded(
          child: Text(text,
              style:
                  AppTextStyles.medium12.copyWith(color: AppColors.slateGray)),
        ),
      ],
    );
  }
}
