import 'package:flutter/material.dart';

import '../../../../common_widgets/app_cached_network_image.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// A lamb's photo with the ordered quantity on its corner.
class FeastLineImage extends StatelessWidget {
  const FeastLineImage(
      {super.key, required this.imageUrl, required this.quantity});

  final String? imageUrl;
  final int quantity;

  static const double _size = 72;
  static const double _badgeOffset = -6;

  @override
  Widget build(BuildContext context) {
    final imageUrl = this.imageUrl;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: imageUrl != null
              ? AppCachedNetworkImage(
                  imageUrl: imageUrl, width: _size, height: _size)
              : const SizedBox.square(
                  dimension: _size,
                  child: ColoredBox(color: AppColors.snowBlue)),
        ),
        PositionedDirectional(
          top: _badgeOffset,
          start: _badgeOffset,
          child: Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
                color: AppColors.red, shape: BoxShape.circle),
            child: Text('$quantity',
                style: AppTextStyles.bold12
                    .copyWith(color: Colors.white, height: 1)),
          ),
        ),
      ],
    );
  }
}
