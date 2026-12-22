import 'package:flutter/material.dart';
import 'package:widam/src/features/layouts/presentation/item/item_view.dart';

import '../../layouts/domain/block.dart';
import '../domain/block_types.dart';
import 'banner/banner_view.dart';
import 'item_groups/item_groups_view.dart';
import 'tiles/tiles_grid_view.dart';

class BlockDataItem extends StatelessWidget {
  const BlockDataItem({super.key, required this.block});
  final Block block;
  @override
  Widget build(BuildContext context) {
    return switch (block.blockType) {
      BlockTypes.banner =>
        BannerView(banners: block.data, viewType: block.bannerView),
      BlockTypes.itemGroup => ItemGroupsView(
          showTitleBlock: block.showTitleBlock != 0,
          itemGroups: block.data,
          viewType: block.viewType!,
          backgroundColor: block.itemGroupBackground),
      BlockTypes.item => ItemView(block: block),
      BlockTypes.tile => TilesGridView(tiles: block.data),
      _ => const SizedBox.shrink()
    };
  }
}
