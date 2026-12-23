import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../items/application/item_details_service.dart';
import '../../items/domain/item_details/item_details.dart';

part 'feast_item_details_provider.g.dart';

/// The lamb with the kitchens that cook it, shared by the kitchen sheet and
/// the item page.
@riverpod
Future<ItemDetails> feastItemDetails(Ref ref, String itemId) => ref
    .watch(itemDetailsServiceProvider)
    .getItemDetails(itemId: itemId, ref: ref);
