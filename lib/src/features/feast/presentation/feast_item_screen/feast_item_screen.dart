import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../items/domain/item_details/item_details.dart';
import 'feast_item_body.dart';
import 'feast_item_controller.dart';

/// The options of a feast lamb in one kitchen.
@RoutePage()
class FeastItemScreen extends StatelessWidget {
  const FeastItemScreen({
    super.key,
    required this.itemId,
    this.kitchenId,
    this.cartLine,
  });

  final String itemId;

  /// The page asks for the kitchen when `null`.
  final String? kitchenId;

  /// The cart line to edit; `null` for a new one.
  final ItemDetails? cartLine;

  @override
  Widget build(BuildContext context) {
    final FeastItemArgs args =
        (itemId: itemId, kitchenId: kitchenId, cartLine: cartLine);
    return Scaffold(
      backgroundColor: Colors.white,
      body: FeastItemBody(args: args),
    );
  }
}
