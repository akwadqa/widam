import 'package:flutter/material.dart';
import '../../../common_widgets/app_cached_network_image.dart';
import '../../layouts/domain/block.dart';
import '../domain/block_types.dart';
import '../../../theme/app_colors.dart';

import 'block_data_item.dart';
import 'categories/categories_block_view.dart';
import 'category_circles/category_circles_block_view.dart';
import 'category_tiles/category_tiles_block_view.dart';
import 'mubadara/mubadara_block_view.dart';
import 'utils/block_background.dart';
import 'widgets/block_section_header.dart';

class BlockItem extends StatelessWidget {
  const BlockItem({super.key, required this.block});

  final Block block;

  static const String _squareViewType = 'Square';
  static const String _horizontalScrollViewType = 'Horizontal Scroll';
  static const EdgeInsets _sectionHeaderPadding = EdgeInsets.only(
    left: BlockSectionHeader.horizontalPadding,
    right: BlockSectionHeader.horizontalPadding,
    bottom: 14,
  );

  /// Square category grids that show the category names use the new
  /// designs; the ones without names keep the old grid.
  bool get _isNamedSquareItemGroups =>
      block.blockType == BlockTypes.itemGroup &&
      block.viewType == _squareViewType &&
      block.showTitleBlock != 0;

  bool get _hasWhiteItemBackground {
    final itemBackground = block.itemGroupBackground;
    return itemBackground == null ||
        AppColors.hexToColor(itemBackground).toARGB32() ==
            Colors.white.toARGB32();
  }

  /// Horizontal category image lists ("Within everyone's reach") keep their
  /// old content and only get the new section header.
  bool get _usesSectionHeader =>
      block.blockType == BlockTypes.itemGroup &&
      block.viewType == _horizontalScrollViewType &&
      block.showTitleBlock != 0;

  @override
  Widget build(BuildContext context) {
    if (block.blockType == BlockTypes.mubadara) {
      return MubadaraBlockView(block: block);
    }
    if (block.blockType == BlockTypes.featuredItemGroup) {
      return CategoryCirclesBlockView(block: block);
    }
    if (_isNamedSquareItemGroups) {
      // TODO(category-tiles): the API has no field that tells these designs
      // apart, so they are picked from the data: "Meat corner" is the only
      // one with a title icon. "Latest products" is sent as a "Featured Item
      // Group" from now on; the white background check below keeps the
      // servers that still send it as an "Item Group" working, remove it
      // once they all moved.
      if (block.icon != null) return CategoryTilesBlockView(block: block);
      if (_hasWhiteItemBackground) {
        return CategoryCirclesBlockView(block: block);
      }
      return CategoriesBlockView(block: block);
    }
    final backgroundColor = AppColors.hexToColor(block.background);
    // The carousel adds its own side margins; stacked banners do not.
    final isBannerCarousel = block.blockType == BlockTypes.banner &&
        block.bannerView == BannerViewType.horizontal &&
        block.data is List &&
        block.data.length > 1;
    final withoutHorizontalPadding = block.viewType == 'Circle' ||
        block.viewType == 'Horizontal Scroll' ||
        block.blockType == BlockTypes.item;
    const titlePadding = EdgeInsets.only(right: 10, left: 10, bottom: 10);

    Widget buildTitle() {
      if (block.showTitle == 0) {
        return const SizedBox.shrink();
      }
      if (block.icon != null) {
        return Padding(
          padding: titlePadding,
          child: AppCachedNetworkImage(imageUrl: block.icon!, height: 30),
        );
      } else if (block.title == null) {
        return const SizedBox.shrink();
      }
      return Flexible(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: titlePadding,
            child: Text(
              block.title!,
              style: const TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.w700,
                  color: Colors.black),
            ),
          ),
        ),
      );
    }

    return Container(
      decoration:
          blockBackground(backgroundColor, hasGradient: block.hasGradient),
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          if (_usesSectionHeader)
            _buildSectionHeader()
          else
            Row(children: [buildTitle()]),
          Padding(
            padding: isBannerCarousel || withoutHorizontalPadding
                ? EdgeInsets.zero
                : const EdgeInsets.symmetric(horizontal: 10),
            child: BlockDataItem(block: block),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    final title = block.title;
    if (block.showTitle == 0 || title == null) return const SizedBox.shrink();
    return Padding(
      padding: _sectionHeaderPadding,
      // The cards here are images with no background color of their own, so
      // the bar uses a fixed light blue ("item_group_background" is white).
      child: BlockSectionHeader(title: title, accentColor: AppColors.babyBlue),
    );
  }
}
