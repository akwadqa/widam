import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';

/// The round tick on a selected or completed option.
class MubadaraItemCheckBadge extends StatelessWidget {
  const MubadaraItemCheckBadge(
      {super.key, this.size = 22, this.color = AppColors.navyBlue});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(Icons.check_rounded, size: size * 0.64, color: Colors.white),
    );
  }
}
