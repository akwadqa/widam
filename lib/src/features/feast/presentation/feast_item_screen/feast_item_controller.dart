import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../addresses/application/local_location_info.dart';
import '../../../cart/data/cart_repository.dart';
import '../../../cart/presentation/cart_body/cart_controller.dart';
import '../../../items/domain/item_details/item_details.dart';
import '../../domain/feast_kitchen_x.dart';
import '../../domain/feast_options.dart';
import '../../domain/feast_selection.dart';
import 'feast_item_state.dart';

part 'feast_item_controller.g.dart';

/// Which lamb is open: a new one with its kitchen, or [cartLine] to edit.
typedef FeastItemArgs = ({
  String itemId,
  String? kitchenId,
  ItemDetails? cartLine,
});

@riverpod
class FeastItemController extends _$FeastItemController {
  @override
  FeastItemState build(FeastItemArgs args) {
    final line = args.cartLine;
    final feast = line?.feast;
    return FeastItemState(
      kitchenId: args.kitchenId ?? feast?.kitchenId,
      selected: {
        for (final option in feast?.options ?? const [])
          option.optionId: option.value,
      },
      quantity: line?.qtyInCart?.toInt() ?? 1,
    );
  }

  /// Each kitchen has its own options, so another one starts empty.
  void selectKitchen(String kitchenId) {
    if (kitchenId == state.kitchenId) return;
    state = state.copyWith(kitchenId: kitchenId, selected: const {});
  }

  void selectValue(FeastKitchen kitchen, String optionId, String value) =>
      state = state.copyWith(
          selected: kitchen.normalize({...state.selected, optionId: value}));

  void setQuantity(int quantity) => state = state.copyWith(quantity: quantity);

  /// Adds the feast to the cart, or saves the edited line.
  Future<void> save(FeastKitchen kitchen, {required int quantity}) async {
    if (state.save.isLoading) return;
    final cartRepository = ref.read(cartRepositoryProvider);
    final cartController = ref.read(cartControllerProvider.notifier);
    final warehouseId = ref.read(localLocationInfoProvider).warehouseId;
    state = state.copyWith(save: const AsyncLoading());
    try {
      final cart = await cartRepository.updateFeastLine(
        itemId: args.itemId,
        quantity: quantity,
        row: args.cartLine?.row,
        selection: FeastSelection(
          kitchenId: kitchen.kitchenId,
          values: kitchen.normalize(state.selected),
        ),
        warehouseId: warehouseId,
      );
      cartController.updateCart(cart);
      if (!ref.mounted) return;
      state = state.copyWith(save: const AsyncData(null));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(save: AsyncError(error, stackTrace));
    }
  }
}
