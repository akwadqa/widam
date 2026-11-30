import 'package:flutter/material.dart';

import '../../../../items/domain/item/item.dart';
import '../utils/mubadara_block_dimensions.dart';
import 'mubadara_block_item_card.dart';

/// Horizontally scrollable row of Mubadara cards. All cards share the height
/// of the tallest one so their "Book now" buttons line up.
class MubadaraBlockItemsList extends StatelessWidget {
  const MubadaraBlockItemsList({
    super.key,
    required this.items,
    this.attributionToken,
  });

  final List<Item> items;
  final String? attributionToken;

  @override
  Widget build(BuildContext context) {
    return MubadaraBlockHorizontalRow(
      itemsCount: items.length,
      itemBuilder: (index, cardWidth) => MubadaraBlockItemCard(
        item: items[index],
        width: cardWidth,
        attributionToken: attributionToken,
      ),
    );
  }
}

/// Layout shared by the list and its skeleton: horizontal scroll with the
/// block padding and same-height cards sized by [MubadaraBlockDimensions].
class MubadaraBlockHorizontalRow extends StatelessWidget {
  const MubadaraBlockHorizontalRow({
    super.key,
    required this.itemsCount,
    required this.itemBuilder,
  });

  final int itemsCount;
  final Widget Function(int index, double cardWidth) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final cardWidth = MubadaraBlockDimensions.cardWidth(
        constraints.maxWidth,
        itemsCount: itemsCount,
      );
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
            horizontal: MubadaraBlockDimensions.horizontalPadding),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var index = 0; index < itemsCount; index++) ...[
                if (index > 0)
                  const SizedBox(width: MubadaraBlockDimensions.itemsSpacing),
                itemBuilder(index, cardWidth),
              ],
            ],
          ),
        ),
      );
    });
  }
}
