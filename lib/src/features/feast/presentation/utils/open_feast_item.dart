import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../routing/app_router.gr.dart';
import '../feast_kitchen_sheet/feast_kitchen_sheet.dart';

/// Asks for the kitchen, then opens the lamb's page with its options.
Future<void> openFeastItem(BuildContext context,
    {required String itemId}) async {
  final kitchenId = await showFeastKitchenSheet(context, itemId: itemId);
  if (kitchenId == null || !context.mounted) return;
  await context
      .pushRoute(FeastItemScreen(itemId: itemId, kitchenId: kitchenId));
}
