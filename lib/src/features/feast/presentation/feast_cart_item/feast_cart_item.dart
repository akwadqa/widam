import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/app_stacked_loading_indicator.dart';
import '../../../../common_widgets/banner/app_banner_dialog.dart';
import '../../../../common_widgets/small_red_container.dart';
import '../../../../global_providers/global_providers.dart';
import '../../../../routing/app_router.gr.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../cart/application/cart_service.dart';
import '../../../cart/presentation/cart_body/cart_item/cart_item_delete_button.dart';
import '../../../cart/presentation/utils/cart_amounts.dart';
import '../../../items/domain/item_details/item_details.dart';
import '../widgets/feast_line_card.dart';

/// A feast in the cart. Its quantity changes on its own page, with the
/// options.
class FeastCartItem extends ConsumerWidget {
  const FeastCartItem({super.key, required this.item});

  final ItemDetails item;

  void _onDelete(WidgetRef ref) {
    if (ref.read(canVibrateProvider).value ?? false) {
      Vibrate.feedback(FeedbackType.warning);
    }
    ref
        .read(updateCartProvider.notifier)
        .deleteFeastLine(itemId: item.websiteItemId, row: item.row);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(updateCartProvider, (previous, next) {
      if (next case AsyncError(:final error, :final stackTrace)) {
        showAppBannerDialog(context, error.toString(), stackTrace);
      }
    });
    final feast = item.feast;
    if (feast == null) return const SizedBox.shrink();
    final s = S.of(context);
    final isUpdating = ref.watch(updateCartProvider).isLoading;
    final quantity = (item.qtyInCart ?? 0).toInt();
    final isOutOfStock = item.inStock == 0;
    return AppStackedLoadingIndicator(
      isLoading: isUpdating,
      child: FeastLineCard(
        name: item.websiteItemName,
        imageUrl: item.additionalImages.firstOrNull?.image,
        quantity: quantity,
        total: item.lineTotal(quantity),
        currency: item.price.currency,
        feast: feast,
        trailing: CartItemDeleteButton(
            onPressed: isUpdating ? null : () => _onDelete(ref)),
        footer: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isOutOfStock)
              SmallRedContainer(text: s.outOfStock)
            else if (feast.isUnavailable)
              SmallRedContainer(text: s.feastUnavailable),
            if (!isOutOfStock)
              InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: () => context.pushRoute(FeastItemScreen(
                    itemId: item.websiteItemId, cartLine: item)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(s.editFeastOptions,
                      style: AppTextStyles.bold12
                          .copyWith(color: AppColors.vividCerulean)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
