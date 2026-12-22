import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../../../utils/utils.dart';
import '../../domain/basic_item_group/basic_item_group.dart';
import '../../domain/block.dart';
import '../item_groups/item_groups_bottom_sheet.dart';
import '../utils/block_background.dart';
import '../widgets/block_section_header.dart';
import 'utils/categories_block_dimensions.dart';
import 'widgets/categories_block_item_card.dart';

/// "Shop by category" block: header with "View all", then the categories
/// in [CategoriesBlockDimensions.rowsCount] rows that scroll horizontally
/// together, with dots under them when they scroll.
class CategoriesBlockView extends StatelessWidget {
  const CategoriesBlockView({super.key, required this.block});

  final Block block;

  static const double _verticalPadding = 12;
  static const double _headerSpacing = 14;
  static const EdgeInsets _headerPadding = EdgeInsets.symmetric(
      horizontal: CategoriesBlockDimensions.horizontalPadding);

  @override
  Widget build(BuildContext context) {
    final data = block.data;
    final itemGroups = data is List<BasicItemGroup> ? data : const <BasicItemGroup>[];
    if (itemGroups.isEmpty) return const SizedBox.shrink();

    final itemBackground = block.itemGroupBackground;
    final accentColor = itemBackground != null
        ? AppColors.hexToColor(itemBackground)
        : AppColors.iceBlue;
    final header = _buildHeader(context, itemGroups, accentColor);

    return DecoratedBox(
      decoration: blockBackground(
        AppColors.hexToColor(block.background),
        hasGradient: block.hasGradient,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: _verticalPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (header != null) ...[
              Padding(padding: _headerPadding, child: header),
              const SizedBox(height: _headerSpacing),
            ],
            _CategoriesGrid(
              itemGroups: itemGroups,
              imageBackgroundColor: accentColor,
              showTitles: block.showTitleBlock != 0,
            ),
          ],
        ),
      ),
    );
  }

  Widget? _buildHeader(BuildContext context,
      List<BasicItemGroup> itemGroups, Color accentColor) {
    if (block.showTitle == 0) return null;
    final title = block.title;
    if (title == null) return null;
    return BlockSectionHeader(
      title: title,
      accentColor: accentColor,
      onViewAll: () => showAdaptiveModalBottomSheet(
        context: context,
        builder: (context) => ItemGroupsBottomSheet(
          backgroundColor:
              block.itemGroupBackground ?? _toHex(accentColor),
          itemGroups: itemGroups,
        ),
      ),
    );
  }
}

/// `#AARRGGBB` string, as [ItemGroupsBottomSheet] expects a hex color.
String _toHex(Color color) =>
    '#${color.toARGB32().toRadixString(16).padLeft(8, '0')}';

class _CategoriesGrid extends StatefulWidget {
  const _CategoriesGrid({
    required this.itemGroups,
    required this.imageBackgroundColor,
    required this.showTitles,
  });

  final List<BasicItemGroup> itemGroups;
  final Color imageBackgroundColor;
  final bool showTitles;

  @override
  State<_CategoriesGrid> createState() => _CategoriesGridState();
}

class _CategoriesGridState extends State<_CategoriesGrid> {
  final ScrollController _scrollController = ScrollController();

  static const double _dotsSpacing = 14;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemGroups = widget.itemGroups;
    final rows = CategoriesBlockDimensions.rowsFor(itemGroups.length);
    final columns = CategoriesBlockDimensions.columnsCount(itemGroups.length);
    final pages = CategoriesBlockDimensions.pagesCount(columns);

    return LayoutBuilder(builder: (context, constraints) {
      final cardWidth = CategoriesBlockDimensions.cardWidth(
        constraints.maxWidth,
        columns: columns,
      );
      return Column(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
                horizontal: CategoriesBlockDimensions.horizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var row = 0; row < rows; row++) ...[
                  if (row > 0)
                    const SizedBox(height: CategoriesBlockDimensions.rowsSpacing),
                  _buildRow(row, columns, cardWidth),
                ],
              ],
            ),
          ),
          if (pages > 1) ...[
            const SizedBox(height: _dotsSpacing),
            _ScrollDots(controller: _scrollController, pagesCount: pages),
          ],
        ],
      );
    });
  }

  /// Items fill the rows in order: row `r` holds items
  /// `r * columns` to `r * columns + columns - 1`.
  Widget _buildRow(int row, int columns, double cardWidth) {
    final itemGroups = widget.itemGroups;
    final start = row * columns;
    final end = (start + columns).clamp(0, itemGroups.length);
    return Row(
      children: [
        for (var index = start; index < end; index++) ...[
          if (index > start)
            const SizedBox(width: CategoriesBlockDimensions.columnsSpacing),
          CategoriesBlockItemCard(
            itemGroup: itemGroups[index],
            width: cardWidth,
            imageBackgroundColor: widget.imageBackgroundColor,
            showTitle: widget.showTitles,
          ),
        ],
      ],
    );
  }
}

/// Dots that follow the horizontal scroll of the grid.
class _ScrollDots extends StatelessWidget {
  const _ScrollDots({required this.controller, required this.pagesCount});

  final ScrollController controller;
  final int pagesCount;

  static const double _dotSize = 6;
  static const Size _activeDotSize = Size(18, 6);

  double get _position {
    if (!controller.hasClients) return 0;
    final position = controller.position;
    if (!position.hasContentDimensions || position.maxScrollExtent <= 0) {
      return 0;
    }
    final progress = (position.pixels / position.maxScrollExtent).clamp(0.0, 1.0);
    return progress * (pagesCount - 1);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => DotsIndicator(
        dotsCount: pagesCount,
        position: _position.round(),
        decorator: DotsDecorator(
          size: const Size.square(_dotSize),
          activeSize: _activeDotSize,
          spacing: const EdgeInsets.symmetric(horizontal: 3),
          color: AppColors.paleSkyBlue,
          activeColor: AppColors.navyBlue,
          activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(_dotSize / 2)),
        ),
      ),
    );
  }
}
