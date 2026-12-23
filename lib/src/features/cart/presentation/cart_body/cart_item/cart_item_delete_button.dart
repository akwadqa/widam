import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';

class CartItemDeleteButton extends StatelessWidget {
  const CartItemDeleteButton({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  static const double _size = 32;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: S.of(context).removeFromCart,
      child: Material(
        color: AppColors.lightRose,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: const SizedBox.square(
            dimension: _size,
            child: Icon(Icons.delete_outline_rounded,
                size: 18, color: AppColors.crimson),
          ),
        ),
      ),
    );
  }
}
