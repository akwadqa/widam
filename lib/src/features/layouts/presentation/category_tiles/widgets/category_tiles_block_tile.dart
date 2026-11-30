import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../item_groups/presentation/item_group_screen/params_controller.dart';
import '../../../domain/basic_item_group/basic_item_group.dart';

/// Wide category tile on [cardColor]: image on [imageBackgroundColor], the
/// name in up to two lines and an arrow. Tapping it opens the category screen.
class CategoryTilesBlockTile extends ConsumerWidget {
  const CategoryTilesBlockTile({
    super.key,
    required this.itemGroup,
    required this.cardColor,
    required this.imageBackgroundColor,
  });

  final BasicItemGroup itemGroup;
  final Color cardColor;
  final Color imageBackgroundColor;

  static const double _radius = 18;
  static const double _padding = 8;
  static const double _imageSize = 58;
  static const double _imageRadius = 12;
  static const double _arrowSize = 12;
  static const int _nameMaxLines = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Material(
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_radius),
        side: const BorderSide(color: AppColors.solitudeBlue),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          ref.read(paramsControllerProvider.notifier).set(itemGroup.parameters);
          pushItemGroupScreen(
              context: context, itemGroupId: itemGroup.itemGroupId);
        },
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
              _padding, _padding, _padding + 4, _padding),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(_imageRadius),
                child: ColoredBox(
                  color: imageBackgroundColor,
                  child: SizedBox.square(
                    dimension: _imageSize,
                    child:
                        AppCachedNetworkImage(imageUrl: itemGroup.itemGroupImage),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  itemGroup.itemGroupName,
                  maxLines: _nameMaxLines,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bold14
                      .copyWith(color: AppColors.navyBlue, height: 1.3),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: _arrowSize,
                color: AppColors.slateGray,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
