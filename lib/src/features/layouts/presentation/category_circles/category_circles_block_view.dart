import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../domain/basic_item_group/basic_item_group.dart';
import '../../domain/block.dart';
import '../widgets/block_section_header.dart';
import 'widgets/category_circles_block_item.dart';

/// "Latest products" block: a light blue bordered card with the title and
/// the categories as round images with their names. The list always scrolls
/// horizontally and the next circle peeks in at the card edge.
class CategoryCirclesBlockView extends StatelessWidget {
  const CategoryCirclesBlockView({super.key, required this.block});

  final Block block;

  static const double _radius = 28;
  static const double _itemsSpacing = 14;
  static const double _titleSpacing = 14;
  static const EdgeInsets _margin = EdgeInsets.symmetric(
    horizontal: BlockSectionHeader.horizontalPadding,
    vertical: 8,
  );
  static const EdgeInsets _contentPadding = EdgeInsets.symmetric(
      horizontal: BlockSectionHeader.horizontalPadding);

  /// Circles visible across the card; the fraction is the peeking one.
  static const double _visibleItems = 2.75;

  @override
  Widget build(BuildContext context) {
    final data = block.data;
    final itemGroups =
        data is List<BasicItemGroup> ? data : const <BasicItemGroup>[];
    if (itemGroups.isEmpty) return const SizedBox.shrink();
    final title = block.showTitle == 1 ? block.title : null;

    return Padding(
      padding: _margin,
      // Clips the scrolling circles to the rounded corners and draws the
      // border on top of them.
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.ghostWhite,
          borderRadius: BorderRadius.circular(_radius),
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_radius),
          border: Border.all(color: AppColors.solitudeBlue),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 18, bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title != null) ...[
                Padding(
                  padding: _contentPadding,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bold18
                        .copyWith(color: AppColors.navyBlue),
                  ),
                ),
                const SizedBox(height: _titleSpacing),
              ],
              LayoutBuilder(
                builder: (context, constraints) =>
                    _buildItems(itemGroups, _diameter(constraints.maxWidth)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Only the start padding counts: the peeking circle reaches the end edge.
  double _diameter(double availableWidth) {
    final width = availableWidth - _contentPadding.left;
    return (width - _itemsSpacing * _visibleItems.floor()) / _visibleItems;
  }

  Widget _buildItems(List<BasicItemGroup> itemGroups, double diameter) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: _contentPadding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var index = 0; index < itemGroups.length; index++) ...[
            if (index > 0) const SizedBox(width: _itemsSpacing),
            CategoryCirclesBlockItem(
              itemGroup: itemGroups[index],
              diameter: diameter,
            ),
          ],
        ],
      ),
    );
  }
}
