import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../utils/utils.dart';
import '../../../items/presentation/item_group_items_grid.dart';

/// The lambs of the feast category.
class FeastItemsGrid extends ConsumerWidget {
  const FeastItemsGrid({super.key});

  static const double _cardAspectRatio = 0.76;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    listenItemDetailsSheet(ref, context);
    return const ItemGroupItemsGrid(
      childAspectRatio: _cardAspectRatio,
      spacing: 10,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
