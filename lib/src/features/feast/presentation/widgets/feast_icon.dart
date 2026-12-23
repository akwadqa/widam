import 'package:flutter/material.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../theme/app_colors.dart';

class FeastIcon extends StatelessWidget {
  const FeastIcon({super.key, required this.size, this.color = AppColors.orange});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Assets.icons.chefHatIcon.svg(
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
}

/// Stands in for the kitchen's logo, which the API doesn't send.
class FeastKitchenAvatar extends StatelessWidget {
  const FeastKitchenAvatar({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
          color: AppColors.seashell, shape: BoxShape.circle),
      child: FeastIcon(size: size / 2),
    );
  }
}
