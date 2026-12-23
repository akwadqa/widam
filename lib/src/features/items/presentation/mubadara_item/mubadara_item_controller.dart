import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../cart/application/cart_service.dart';
import '../../../recommendations/presentation/frequently_bought_together/frequently_bought_together_controller.dart';
import '../../../recommendations/presentation/recently_viewd/recently_viewd_controller.dart';
import '../../../recommendations/presentation/similar_items/similar_items_controller.dart';
import '../../domain/item_details/item_details.dart';
import '../item_details/item_details_body/pickup_points_form_field/selected_pickup_point_controller.dart';
import '../item_details/item_details_body/quantity_form_field.dart';
import '../item_details/product_option_section.dart';
import 'mubadara_item_state.dart';
import 'utils/mubadara_item_details_x.dart';

part 'mubadara_item_controller.g.dart';

@riverpod
class MubadaraItemController extends _$MubadaraItemController {
  @override
  MubadaraItemState build() => const MubadaraItemState();

  void setQid(String qid) => state = state.copyWith(qid: qid);

  void setQidPhoto(XFile photo) => state = state.copyWith(qidPhoto: photo);

  Future<void> addToCart(ItemDetails item, {String? attributionToken}) async {
    if (state.addToCart.isLoading) return;
    final updateCart = ref.read(updateCartProvider.notifier);
    final quantity = ref.read(quantityProvider);
    final pickupPointId = ref.read(selectedPickupPointControllerProvider);
    final enteredOptions = ref.read(productOptionsControllerProvider);
    final qidPhoto = state.qidPhoto;
    final qid = state.qid;

    state = state.copyWith(addToCart: const AsyncLoading());
    try {
      final isAdded = await updateCart.updateCart(
        itemId: item.websiteItemId,
        quantity: quantity,
        pickupPointId: pickupPointId,
        qid: item.requiresQid ? qid : null,
        file: item.requiresQid ? qidPhoto : null,
        attributionToken: attributionToken,
        isPriceModifier: item.hasSlaughterFee,
        express: item.isUdhiyaItem != 1,
        itemWarehouseId: item.warehouse?.warehouseId,
        productOptions: [
          for (final option in item.productOptions ?? const [])
            if (enteredOptions[option.optionName] case final value?)
              {
                'product_option_name': option.optionName ?? '',
                'product_option_value': value,
              },
        ],
      );
      if (!ref.mounted) return;
      final cartState = ref.read(updateCartProvider);
      final error = cartState.error;
      if (!isAdded && error != null) {
        state = state.copyWith(
            addToCart: AsyncError(
                error, cartState.stackTrace ?? StackTrace.current));
        return;
      }
      _refreshRecommendations(item.websiteItemId, quantity);
      state = state.copyWith(addToCart: const AsyncData(null));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(addToCart: AsyncError(error, stackTrace));
    }
  }

  void _refreshRecommendations(String itemId, int quantity) {
    if (ref.exists(recentlyViewdControllerProvider(itemId))) {
      ref.invalidate(recentlyViewdControllerProvider);
      ref.invalidate(similarItemsControllerProvider);
    }
    ref
        .read(frequentlyBoughtTogetherControllerProvider.notifier)
        .getFrequencyBoughtTogether(itemId, quantity);
  }
}
