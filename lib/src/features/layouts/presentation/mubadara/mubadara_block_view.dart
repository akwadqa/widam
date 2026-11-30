import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../items/domain/item/item.dart';
import '../../data/layouts_repository.dart';
import '../../domain/block.dart';
import '../item/empty_widget.dart';
import 'widgets/mubadara_block_frame.dart';
import 'widgets/mubadara_block_items_list.dart';
import 'widgets/mubadara_block_skeleton.dart';

/// Home "Mubadara" block: a blue card with a header, a horizontally
/// scrollable list of offer items and a booking deadline footer.
///
/// Static blocks carry their items in [Block.data]; dynamic blocks
/// (`isDynamic == 1`) load them from the block endpoint.
class MubadaraBlockView extends StatelessWidget {
  const MubadaraBlockView({super.key, required this.block});

  final Block block;

  @override
  Widget build(BuildContext context) {
    if (block.isDynamic == 1) {
      return _DynamicMubadaraBlock(block: block);
    }
    final data = block.data;
    return _MubadaraBlockContent(
      block: block,
      items: data is List<Item> ? data : const [],
    );
  }
}

class _DynamicMubadaraBlock extends ConsumerWidget {
  const _DynamicMubadaraBlock({required this.block});

  final Block block;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dynamicBlock = ref.watch(blockProvider(blockId: block.blockId));
    return dynamicBlock.when(
      data: (dynamicBlock) =>
          _MubadaraBlockContent(block: block, items: dynamicBlock.data),
      error: (error, stackTrace) =>
          EmptyWidget(message: error.toString(), stackTrace: stackTrace),
      loading: () => MubadaraBlockFrame(
        block: block,
        child: const MubadaraBlockSkeleton(),
      ),
    );
  }
}

class _MubadaraBlockContent extends StatelessWidget {
  const _MubadaraBlockContent({required this.block, required this.items});

  final Block block;
  final List<Item> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    return MubadaraBlockFrame(
      block: block,
      // TODO(mubadara): the API has no background image for the block yet.
      // Pass it here once the backend adds it; null shows the blue gradient.
      backgroundImageUrl: null,
      child: MubadaraBlockItemsList(
        items: items,
        attributionToken: block.attributionToken,
      ),
    );
  }
}
