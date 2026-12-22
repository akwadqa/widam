import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../common_widgets/banner/app_banner_dialog.dart';
import '../../../../../common_widgets/small_red_container.dart';
import '../../../../../global_providers/global_providers.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/amount_format.dart';
import '../../../../items/domain/item_details/item_details.dart';
import '../../../application/cart_service.dart';
import '../../add_to_cart_button/quantity_controller.dart';
import '../../utils/cart_amounts.dart';
import '../widgets/mubadara_tag.dart';
import 'cart_item_quantity.dart';

class CartItemsList extends StatelessWidget {
  const CartItemsList({super.key, required this.items});

  final List<ItemDetails> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, item) in items.indexed)
          Padding(
            key: ValueKey(item.row ?? item.websiteItemId),
            padding: EdgeInsets.only(top: index == 0 ? 0 : 12),
            child: CartItem(itemDetails: item),
          ),
      ],
    );
  }
}

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.itemDetails});
  final ItemDetails itemDetails;

  @override
  Widget build(BuildContext context) {
    // Each line has its own update state, so only that line shows progress.
    return ProviderScope(
      overrides: [
        updateCartProvider.overrideWith(() => UpdateCart()),
        quantityControllerProvider,
      ],
      child: _CartItemCard(item: itemDetails),
    );
  }
}

class _CartItemCard extends ConsumerWidget {
  const _CartItemCard({required this.item});

  final ItemDetails item;

  static const double _imageSize = 92;
  static const double _outOfStockOpacity = 0.4;

  QuantityControllerProvider get _quantityProvider =>
      quantityControllerProvider(item.websiteItemId, item.warehouse?.warehouseId,
          item.minQty.toInt(), item.row);

  void _vibrate(WidgetRef ref, FeedbackType type) {
    if (ref.read(canVibrateProvider).value ?? false) Vibrate.feedback(type);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(updateCartProvider, (previous, next) {
      if (next case AsyncError(:final error, :final stackTrace)) {
        showAppBannerDialog(context, error.toString(), stackTrace);
      }
    });
    final s = S.of(context);
    final isUpdating = ref.watch(updateCartProvider).isLoading;
    final quantity = ref.watch(_quantityProvider);
    final isMubadara = ref.watch(isMubadaraCartProvider);
    final isOutOfStock = item.inStock == 0;
    // Lines with their own row (e.g. one QID each) can only be removed.
    final canChangeQuantity = item.row == null && !isOutOfStock;
    final image = item.additionalImages.firstOrNull?.image;
    final details = [
      for (final attribute in item.websiteItemAttributes ?? const [])
        '${attribute.attributeTitle}: ${attribute.attributeValue.valueTitle}',
    ].join(' · ');
    final qid = item.customerQid;
    Widget dimmed(Widget child) => isOutOfStock
        ? Opacity(opacity: _outOfStockOpacity, child: child)
        : child;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.solitudeBlue),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyBlue.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          dimmed(
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: image != null
                  ? AppCachedNetworkImage(
                      imageUrl: image, width: _imageSize, height: _imageSize)
                  : const SizedBox.square(
                      dimension: _imageSize,
                      child: ColoredBox(color: AppColors.snowBlue)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (isMubadara) ...[
                            const MubadaraTag(),
                            const SizedBox(height: 6),
                          ],
                          dimmed(
                            Text(item.websiteItemName,
                                style: AppTextStyles.bold15
                                    .copyWith(color: AppColors.navyBlue)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _DeleteButton(
                      onPressed: isUpdating
                          ? null
                          : () {
                              _vibrate(ref, FeedbackType.warning);
                              ref
                                  .read(updateCartProvider.notifier)
                                  .deleteItemFromCart(
                                      itemId: item.websiteItemId,
                                      row: item.row);
                            },
                    ),
                  ],
                ),
                if (details.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  dimmed(
                    Text(details,
                        style: AppTextStyles.medium12
                            .copyWith(color: AppColors.slateGray)),
                  ),
                ],
                if (qid != null) ...[
                  const SizedBox(height: 2),
                  dimmed(
                    Text('QID: $qid',
                        textDirection: TextDirection.ltr,
                        style: AppTextStyles.medium12
                            .copyWith(color: AppColors.slateGray)),
                  ),
                ],
                if (isOutOfStock) ...[
                  const SizedBox(height: 6),
                  SmallRedContainer(text: s.outOfStock),
                ],
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: dimmed(
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              formatPrice(item.lineTotal(quantity),
                                  item.price.currency, s),
                              style: AppTextStyles.heavy16
                                  .copyWith(color: AppColors.navyBlue),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CartItemQuantity(
                      quantity: quantity,
                      isLoading: isUpdating,
                      isEditable: canChangeQuantity,
                      onDecrease: quantity > item.minQty.toInt()
                          ? () {
                              _vibrate(ref, FeedbackType.warning);
                              ref
                                  .read(_quantityProvider.notifier)
                                  .decrementQuantity();
                            }
                          : null,
                      onIncrease: quantity < item.maxQty.toInt()
                          ? () {
                              _vibrate(ref, FeedbackType.heavy);
                              ref
                                  .read(_quantityProvider.notifier)
                                  .increamentQuantity();
                            }
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeleteButton extends StatelessWidget {
  const _DeleteButton({required this.onPressed});

  final VoidCallback? onPressed;

  static const double _size = 32;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: S.of(context).removeFromCart,
      child: Material(
        color: AppColors.lightRose,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: const SizedBox.square(
            dimension: _size,
            child: Icon(Icons.delete_outline_rounded,
                size: 18, color: AppColors.crimson),
          ),
        ),
      ),
    );
  }
}
