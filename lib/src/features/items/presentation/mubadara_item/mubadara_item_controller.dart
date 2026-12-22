import 'package:flutter/foundation.dart';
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
import 'utils/qid_photos_merger.dart';

part 'mubadara_item_controller.g.dart';

@riverpod
class MubadaraItemController extends _$MubadaraItemController {
  @override
  MubadaraItemState build() => const MubadaraItemState();

  void setQid(String qid) => state = state.copyWith(qid: qid);

  void setQidFront(XFile photo) => state = state.copyWith(qidFront: photo);

  void setQidBack(XFile photo) => state = state.copyWith(qidBack: photo);

  Future<void> addToCart(ItemDetails item, {String? attributionToken}) async {
    if (state.addToCart.isLoading) return;
    final updateCart = ref.read(updateCartProvider.notifier);
    final quantity = ref.read(quantityProvider);
    final pickupPointId = ref.read(selectedPickupPointControllerProvider);
    final enteredOptions = ref.read(productOptionsControllerProvider);
    final front = state.qidFront;
    final back = state.qidBack;
    final qid = state.qid;

    state = state.copyWith(addToCart: const AsyncLoading());
    XFile? qidPhoto;
    try {
      if (item.requiresQid && front != null && back != null) {
        // The API takes one attachment per line, so both sides go in one image.
        qidPhoto = await mergeQidPhotos(front: front, back: back);
      }
      final isAdded = await updateCart.updateCart(
        itemId: item.websiteItemId,
        quantity: quantity,
        pickupPointId: pickupPointId,
        qid: item.requiresQid ? qid : null,
        file: qidPhoto,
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
    } finally {
      await _deleteQuietly(qidPhoto);
    }
  }

  /// The merged photo is a copy of an ID card, so it does not stay on disk.
  Future<void> _deleteQuietly(XFile? photo) async {
    if (photo == null) return;
    try {
      await deleteMergedQidPhoto(photo);
    } catch (error) {
      debugPrint('Could not delete the merged ID photo: $error');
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
