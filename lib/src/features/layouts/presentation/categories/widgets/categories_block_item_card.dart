import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../item_groups/presentation/item_group_screen/params_controller.dart';
import '../../../domain/basic_item_group/basic_item_group.dart';
import '../utils/categories_block_dimensions.dart';

/// White card of one category: image on a colored box and the name under
/// it. Tapping it opens the category screen.
class CategoriesBlockItemCard extends ConsumerWidget {
  const CategoriesBlockItemCard({
    super.key,
    required this.itemGroup,
    required this.width,
    required this.imageBackgroundColor,
    required this.showTitle,
  });

  final BasicItemGroup itemGroup;
  final double width;
  final Color imageBackgroundColor;
  final bool showTitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final borderRadius =
        BorderRadius.circular(CategoriesBlockDimensions.cardRadius);
    final imageWidth = width - CategoriesBlockDimensions.cardPadding * 2;

    return SizedBox(
      width: width,
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: const BorderSide(color: AppColors.solitudeBlue),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            ref
                .read(paramsControllerProvider.notifier)
                .set(itemGroup.parameters);
            pushItemGroupScreen(
                context: context, itemGroupId: itemGroup.itemGroupId);
          },
          child: Padding(
            padding: const EdgeInsets.all(CategoriesBlockDimensions.cardPadding),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(
                      CategoriesBlockDimensions.imageRadius),
                  child: ColoredBox(
                    color: imageBackgroundColor,
                    child: SizedBox(
                      width: imageWidth,
                      height:
                          imageWidth * CategoriesBlockDimensions.imageAspectRatio,
                      child: AppCachedNetworkImage(
                          imageUrl: itemGroup.itemGroupImage),
                    ),
                  ),
                ),
                if (showTitle) _CategoryName(name: itemGroup.itemGroupName),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryName extends StatelessWidget {
  const _CategoryName({required this.name});

  final String name;

  static const TextStyle _style = AppTextStyles.bold12;

  @override
  Widget build(BuildContext context) {
    final style = _style.copyWith(color: AppColors.navyBlue);
    final lineHeight = MediaQuery.textScalerOf(context)
        .scale(_style.fontSize ?? 0) * _lineHeightFactor;
    return Padding(
      padding: const EdgeInsets.only(
        top: CategoriesBlockDimensions.titleTopSpacing,
        bottom: CategoriesBlockDimensions.titleBottomSpacing,
      ),
      // Reserves two lines so every card in a row has the same height.
      child: SizedBox(
        height: lineHeight * CategoriesBlockDimensions.titleMaxLines,
        child: Center(
          child: Text(
            name,
            maxLines: CategoriesBlockDimensions.titleMaxLines,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: style.copyWith(height: _lineHeightFactor),
          ),
        ),
      ),
    );
  }

  static const double _lineHeightFactor = 1.35;
}
