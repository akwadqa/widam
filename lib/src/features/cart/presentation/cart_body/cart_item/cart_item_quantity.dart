import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/fade_circle_loading_indicator.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// The outlined quantity of a cart line, with − and + when [isEditable].
class CartItemQuantity extends StatelessWidget {
  const CartItemQuantity({
    super.key,
    required this.quantity,
    required this.isLoading,
    required this.isEditable,
    required this.onDecrease,
    required this.onIncrease,
  });

  final int quantity;
  final bool isLoading;
  final bool isEditable;
  final VoidCallback? onDecrease;
  final VoidCallback? onIncrease;

  static const double _height = 36;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final numberStyle =
        AppTextStyles.bold15.copyWith(color: AppColors.navyBlue);
    return Container(
      height: _height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: isEditable ? AppColors.navyBlue : AppColors.borderGray,
            width: 1.5),
      ),
      child: isLoading
          ? const SizedBox(width: 94, child: FadeCircleLoadingIndicator())
          : isEditable
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _StepButton(
                        icon: Icons.remove,
                        label: s.decreaseQuantity,
                        onPressed: onDecrease),
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 22),
                      child: Text('$quantity',
                          textAlign: TextAlign.center, style: numberStyle),
                    ),
                    _StepButton(
                        icon: Icons.add,
                        label: s.increaseQuantity,
                        onPressed: onIncrease),
                  ],
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Center(
                    widthFactor: 1,
                    child: Text('${s.quantity} $quantity',
                        style: AppTextStyles.bold13
                            .copyWith(color: AppColors.navyBlue)),
                  ),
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
        borderRadius: BorderRadius.circular(12),
        onTap: onPressed,
        child: SizedBox.square(
          dimension: 33,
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
