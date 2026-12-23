import 'package:flutter/material.dart';

import '../../../domain/basic_item_group/basic_item_group.dart';
import '../../utils/snapping_scroll_physics.dart';
import '../../widgets/block_section_header.dart';
import '../utils/featured_item_group_colors.dart';
import '../utils/featured_item_group_columns.dart';
import 'featured_item_group_card.dart';

/// Item group cards in one row (up to two groups) or two rows, two columns at
/// a time. More than four groups scroll horizontally, with page dots.
class FeaturedItemGroupCardsList extends StatefulWidget {
  const FeaturedItemGroupCardsList({
    super.key,
    required this.itemGroups,
    required this.colors,
    required this.cardColor,
    required this.showNames,
  });

  final List<BasicItemGroup> itemGroups;
  final FeaturedItemGroupColors colors;
  final Color cardColor;
  final bool showNames;

  static const double spacing = 10;
  static const int visibleColumns = 2;

  @override
  State<FeaturedItemGroupCardsList> createState() =>
      _FeaturedItemGroupCardsListState();
}

class _FeaturedItemGroupCardsListState
    extends State<FeaturedItemGroupCardsList> {
  final _page = ValueNotifier<int>(0);

  static const double _spacing = FeaturedItemGroupCardsList.spacing;
  static const int _visibleColumns = FeaturedItemGroupCardsList.visibleColumns;

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  /// The last page can hold a single column, so it counts as reached at the
  /// end of the list.
  bool _updatePage(ScrollMetrics metrics, double pageExtent, int pagesCount) {
    final page = metrics.pixels >= metrics.maxScrollExtent - 1
        ? pagesCount - 1
        : (metrics.pixels / pageExtent).round();
    _page.value = page.clamp(0, pagesCount - 1);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final columns = featuredItemGroupColumns(widget.itemGroups);
    final pagesCount = (columns.length / _visibleColumns).ceil();
    return LayoutBuilder(builder: (context, constraints) {
      final contentWidth =
          constraints.maxWidth - BlockSectionHeader.horizontalPadding * 2;
      final cardWidth =
          (contentWidth - _spacing * (_visibleColumns - 1)) / _visibleColumns;
      final columnExtent = cardWidth + _spacing;
      return Column(
        children: [
          NotificationListener<ScrollUpdateNotification>(
            onNotification: (notification) => _updatePage(notification.metrics,
                columnExtent * _visibleColumns, pagesCount),
            child: SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: pagesCount > 1
                    ? SnappingScrollPhysics(itemExtent: columnExtent)
                    : const NeverScrollableScrollPhysics(),
                // Keeps the card shadows from being cut.
                clipBehavior: Clip.none,
                padding: const EdgeInsets.symmetric(
                    horizontal: BlockSectionHeader.horizontalPadding),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: _spacing,
                  children: [
                    for (final column in columns)
                      Column(
                        spacing: _spacing,
                        children: [
                          for (final itemGroup in column)
                            FeaturedItemGroupCard(
                              itemGroup: itemGroup,
                              width: cardWidth,
                              color: widget.cardColor,
                              showName: widget.showNames,
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
          if (pagesCount > 1) ...[
            const SizedBox(height: 14),
            ValueListenableBuilder(
              valueListenable: _page,
              builder: (context, page, _) => _PageDots(
                  count: pagesCount, current: page, colors: widget.colors),
            ),
          ],
        ],
      );
    });
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({
    required this.count,
    required this.current,
    required this.colors,
  });

  final int count;
  final int current;
  final FeaturedItemGroupColors colors;

  static const double _size = 6;
  static const double _activeWidth = 18;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: _size,
      children: [
        for (var index = 0; index < count; index++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: index == current ? _activeWidth : _size,
            height: _size,
            decoration: BoxDecoration(
              color: index == current ? colors.activeDot : colors.inactiveDot,
              borderRadius: BorderRadius.circular(_size / 2),
            ),
          ),
      ],
    );
  }
}
