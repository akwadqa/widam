import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../theme/app_colors.dart';
import '../../domain/basic_item_group/basic_item_group.dart';
import '../../domain/block.dart';
import '../utils/item_group_navigation.dart';
import 'utils/featured_item_group_colors.dart';
import 'widgets/featured_item_group_cards_list.dart';
import 'widgets/featured_item_group_frame.dart';

/// Home "Featured Item Group" block: the item groups the API sends in the
/// block, on a colored card in one or two rows that scroll horizontally.
class FeaturedItemGroupBlockView extends ConsumerWidget {
  const FeaturedItemGroupBlockView({super.key, required this.block});

  final Block block;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = block.data;
    final itemGroups =
        data is List<BasicItemGroup> ? data : const <BasicItemGroup>[];
    if (itemGroups.isEmpty) return const SizedBox.shrink();

    final color = AppColors.hexToColor(block.background);
    final cardColor = block.itemGroupBackground;
    // "View all" needs one destination, so it is hidden for several groups.
    final onViewAll = itemGroups.length == 1
        ? () => openItemGroup(
            context: context, ref: ref, itemGroup: itemGroups.first)
        : null;

    Widget buildSection(FeaturedItemGroupColors colors) =>
        FeaturedItemGroupFrame(
          title: block.showTitle != 0 ? block.title : null,
          colors: colors,
          onViewAll: onViewAll,
          child: FeaturedItemGroupCardsList(
            itemGroups: itemGroups,
            colors: colors,
            cardColor: cardColor != null
                ? AppColors.hexToColor(cardColor)
                : Colors.white,
            showNames: block.showTitleBlock != 0,
          ),
        );

    if (!block.hasGradient) {
      return buildSection(FeaturedItemGroupColors.flat(color));
    }
    // TODO(featured-gradient): temporary. The block is shown twice to compare
    // the two gradients; keep the chosen section and delete the other one with
    // its FeaturedItemGroupColors factory.
    return Column(
      children: [
        buildSection(FeaturedItemGroupColors.shades(color)),
        buildSection(FeaturedItemGroupColors.toGreen(color)),
      ],
    );
  }
}
