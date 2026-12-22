import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../domain/basic_item_group/basic_item_group.dart';
import '../../domain/block.dart';
import '../widgets/block_section_header.dart';
import 'widgets/category_tiles_block_tile.dart';

/// "Meat corner" block: the title, then the categories as wide tiles in
/// two columns (image, name and an arrow).
class CategoryTilesBlockView extends StatelessWidget {
  const CategoryTilesBlockView({super.key, required this.block});

  final Block block;

  static const int _columnsCount = 2;
  static const double _horizontalPadding = 16;
  static const double _columnsSpacing = 14;
  static const double _rowsSpacing = 12;
  static const double _verticalPadding = 12;
  static const double _headerSpacing = 16;

  @override
  Widget build(BuildContext context) {
    final data = block.data;
    final itemGroups =
        data is List<BasicItemGroup> ? data : const <BasicItemGroup>[];
    if (itemGroups.isEmpty) return const SizedBox.shrink();

    // `background` colors the tiles and `item_group_background` the image
    // boxes and the title bar.
    final cardColor = AppColors.hexToColor(block.background);
    final itemBackground = block.itemGroupBackground;
    final imageColor = itemBackground != null
        ? AppColors.hexToColor(itemBackground)
        : AppColors.lightGrayishRed;
    // TODO(category-tiles): the API sends the title in English ("Meat Court")
    // for both languages; only the icon image is translated.
    final title = block.showTitle == 1 ? block.title : null;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _horizontalPadding,
        vertical: _verticalPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            BlockSectionHeader(
              title: title,
              accentColor: imageColor,
              dotColor: AppColors.red,
            ),
            const SizedBox(height: _headerSpacing),
          ],
          for (var start = 0;
              start < itemGroups.length;
              start += _columnsCount) ...[
            if (start > 0) const SizedBox(height: _rowsSpacing),
            _buildRow(itemGroups, start, cardColor, imageColor),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(List<BasicItemGroup> itemGroups, int start,
      Color cardColor, Color imageColor) {
    return Row(
      children: [
        for (var column = 0; column < _columnsCount; column++) ...[
          if (column > 0) const SizedBox(width: _columnsSpacing),
          Expanded(
            child: start + column < itemGroups.length
                ? CategoryTilesBlockTile(
                    itemGroup: itemGroups[start + column],
                    cardColor: cardColor,
                    imageBackgroundColor: imageColor,
                    hasGradient: block.hasGradient,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ],
    );
  }
}
