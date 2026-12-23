import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../domain/basic_item_group/basic_item_group.dart';
import '../../utils/item_group_navigation.dart';

/// Card of one item group: its image over its name. All cards have the same
/// height.
class FeaturedItemGroupCard extends ConsumerWidget {
  const FeaturedItemGroupCard({
    super.key,
    required this.itemGroup,
    required this.width,
    required this.color,
    required this.showName,
  });

  final BasicItemGroup itemGroup;
  final double width;
  final Color color;
  final bool showName;

  static const double _radius = 20;
  static const double _imageRadius = 14;
  static const double _imageHeight = 136;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final borderRadius = BorderRadius.circular(_radius);
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: color,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () =>
              openItemGroup(context: context, ref: ref, itemGroup: itemGroup),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(_imageRadius),
                  child: AppCachedNetworkImage(
                    imageUrl: itemGroup.itemGroupImage,
                    height: _imageHeight,
                    fit: BoxFit.contain,
                  ),
                ),
                if (showName) ...[
                  const SizedBox(height: 8),
                  Text(
                    itemGroup.itemGroupName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style:
                        AppTextStyles.bold14.copyWith(color: AppColors.navyBlue),
                  ),
                  const SizedBox(height: 4),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
