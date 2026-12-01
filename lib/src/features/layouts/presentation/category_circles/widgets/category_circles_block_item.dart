import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../domain/basic_item_group/basic_item_group.dart';
import '../../utils/item_group_navigation.dart';

/// Round category image on a white circle with the name under it. Tapping
/// it opens the category screen.
class CategoryCirclesBlockItem extends ConsumerWidget {
  const CategoryCirclesBlockItem({
    super.key,
    required this.itemGroup,
    required this.diameter,
  });

  final BasicItemGroup itemGroup;
  final double diameter;

  static const double _nameSpacing = 8;
  static const int _nameMaxLines = 2;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: diameter,
      child: InkWell(
        onTap: () =>
            openItemGroup(context: context, ref: ref, itemGroup: itemGroup),
        customBorder: const StadiumBorder(),
        child: Column(
          children: [
            ClipOval(
              child: ColoredBox(
                color: Colors.white,
                child: SizedBox.square(
                  dimension: diameter,
                  child: AppCachedNetworkImage(
                      imageUrl: itemGroup.itemGroupImage),
                ),
              ),
            ),
            const SizedBox(height: _nameSpacing),
            Text(
              itemGroup.itemGroupName,
              maxLines: _nameMaxLines,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyles.bold15.copyWith(color: AppColors.navyBlue),
            ),
          ],
        ),
      ),
    );
  }
}
