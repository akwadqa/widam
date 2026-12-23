import 'package:flutter/material.dart';
import 'package:widam/src/features/feast/presentation/widgets/feast_item_card.dart';
import 'package:widam/src/features/items/domain/item/item.dart';
import 'package:widam/src/features/items/presentation/item_card/item_card.dart';

class ItemsGrid extends StatelessWidget {
  const ItemsGrid({
    super.key,
    required this.items,
    this.childAspectRatio = 0.67,
    this.spacing = 8,
    this.padding =
        const EdgeInsetsDirectional.only(start: 8.0, bottom: 8.0, end: 10.0),
  });

  final List<Item> items;
  final double childAspectRatio;
  final double spacing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
        // primary: false, // ✅ IMPORTANT/s
  physics: const NeverScrollableScrollPhysics(), // ✅ IMPORTANT
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
      ),
      padding: padding,
      itemBuilder: (context, index) {
        final item = items[index];
        return item.isFeastItem == 1
            ? FeastItemCard(item: item)
            : ItemCard(item: item);
      },
    );
  }
}
