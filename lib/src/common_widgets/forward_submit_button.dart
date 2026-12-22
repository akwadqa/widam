import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// The navy button of the cart and checkout bottom bars.
class ForwardSubmitButton extends StatelessWidget {
  const ForwardSubmitButton({
    super.key,
    required this.onPressed,
    required this.title,
    this.hasArrow = true,
  });

  final VoidCallback? onPressed;
  final String title;
  final bool hasArrow;

  static const double _height = 54;
  static const double _radius = 16;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_radius),
        boxShadow: [
          if (onPressed != null)
            BoxShadow(
              color: AppColors.navyBlue.withValues(alpha: 0.25),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: _height,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.navyBlue,
            foregroundColor: Colors.white,
            disabledBackgroundColor: AppColors.mistGray,
            disabledForegroundColor: AppColors.steelGray,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_radius)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(title, style: AppTextStyles.bold16),
                ),
              ),
              if (hasArrow) ...[
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios_rounded, size: 14),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
