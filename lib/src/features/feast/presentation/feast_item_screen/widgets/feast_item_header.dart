import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../items/domain/item_details/item_details.dart';

/// The lamb's photo with the back button on it.
class FeastItemHeader extends StatelessWidget {
  const FeastItemHeader({super.key, required this.item});

  final ItemDetails item;

  static const double height = 250;
  static const double _buttonSize = 40;

  @override
  Widget build(BuildContext context) {
    final image = item.additionalImages.firstOrNull?.image;
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (image != null)
            AppCachedNetworkImage(imageUrl: image)
          else
            const ColoredBox(color: AppColors.snowBlue),
          PositionedDirectional(
            top: MediaQuery.paddingOf(context).top + 12,
            start: 16,
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              elevation: 3,
              shadowColor: AppColors.navyBlue.withValues(alpha: 0.25),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => context.maybePop(),
                child: SizedBox.square(
                  dimension: _buttonSize,
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 18,
                    color: AppColors.navyBlue,
                    semanticLabel:
                        MaterialLocalizations.of(context).backButtonTooltip,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
