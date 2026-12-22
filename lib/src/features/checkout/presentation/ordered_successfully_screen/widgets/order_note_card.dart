import 'package:flutter/material.dart';

import '../../../../../theme/app_text_styles.dart';

/// A tinted note with an icon, such as what to bring to the pickup point.
class OrderNoteCard extends StatelessWidget {
  const OrderNoteCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.text,
    required this.textColor,
    required this.color,
    required this.borderColor,
  });

  final IconData icon;
  final Color iconColor;
  final String text;
  final Color textColor;
  final Color color;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: AppTextStyles.medium13
                    .copyWith(color: textColor, height: 1.6)),
          ),
        ],
      ),
    );
  }
}
