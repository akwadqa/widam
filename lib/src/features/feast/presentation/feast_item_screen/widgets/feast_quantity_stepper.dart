import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// The number of lambs with the same options.
class FeastQuantityStepper extends StatelessWidget {
  const FeastQuantityStepper({
    super.key,
    required this.quantity,
    required this.minQuantity,
    required this.maxQuantity,
    required this.onChanged,
  });

  final int quantity;
  final int minQuantity;
  final int maxQuantity;
  final ValueChanged<int> onChanged;

  static const double _height = 38;
  static const _border = BorderSide(color: AppColors.borderGray);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Container(
      height: _height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: const Border.fromBorderSide(_border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepButton(
            icon: Icons.add_rounded,
            label: s.increaseQuantity,
            onPressed:
                quantity < maxQuantity ? () => onChanged(quantity + 1) : null,
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 30),
            alignment: Alignment.center,
            decoration: const BoxDecoration(
                border: Border.symmetric(vertical: _border)),
            child: Text('$quantity',
                style:
                    AppTextStyles.bold15.copyWith(color: AppColors.navyBlue)),
          ),
          _StepButton(
            icon: Icons.remove_rounded,
            label: s.decreaseQuantity,
            onPressed:
                quantity > minQuantity ? () => onChanged(quantity - 1) : null,
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton(
      {required this.icon, required this.label, required this.onPressed});

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onPressed,
        child: SizedBox(
          width: 38,
          height: double.infinity,
          child: Icon(icon,
              size: 18,
              semanticLabel: label,
              color: onPressed != null
                  ? AppColors.navyBlue
                  : AppColors.periwinkleGray),
        ),
      ),
    );
  }
}
