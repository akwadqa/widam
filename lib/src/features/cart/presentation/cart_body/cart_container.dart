import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';

class CartContainer extends StatelessWidget {
  const CartContainer(
      {super.key, required this.child, this.withoutPadding = false});
  final Widget child;
  final bool withoutPadding;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.solitudeBlue),
        boxShadow: [
          BoxShadow(
              blurRadius: 18,
              color: AppColors.navyBlue.withValues(alpha: 0.05),
              offset: const Offset(0, 6))
        ],
      ),
      padding: withoutPadding
          ? const EdgeInsets.only(top: 16)
          : const EdgeInsets.all(14),
      child: child,
    );
  }
}
