import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/amount_format.dart';
import '../../../../cart/domain/cart/cart.dart';
import '../../../../cart/presentation/cart_body/widgets/mubadara_tag.dart';
import '../../../../cart/presentation/utils/cart_amounts.dart';
import '../../../../checkout/presentation/checkout_body/order_summary_container.dart';
import '../../../../feast/presentation/widgets/feast_line_details.dart';
import '../../../../items/domain/item_details/item_details.dart';
import 'mubadara_checkout_section.dart';

/// Products, slaughter fees, delivery or pickup fee, discount and grand total.
class MubadaraCheckoutSummary extends StatelessWidget {
  const MubadaraCheckoutSummary({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final fulfilment = cart.fulfilment;
    final isPickup = fulfilment?.isPickup ?? false;
    // Carts that are only collected (e.g. Udhiyah) have no delivery fee.
    final hasFee = fulfilment != null || cart.pickup != 1;
    final isFreePickup = isPickup && cart.totalCharges == 0;
    final discount = cart.totalDiscountAmount ?? 0;
    String price(num amount) => formatPrice(amount, cart.currency, s);
    return MubadaraCheckoutSection(
      title: s.orderSummary,
      child: OrderSummaryContainer(
        lines: [
          OrderSummaryLine(
              label: s.cartTotal, value: price(cart.productsTotal)),
          if (cart.slaughterFees > 0)
            OrderSummaryLine(
                label: s.slaughterAndCuttingFees,
                value: price(cart.slaughterFees)),
          if (cart.totalFeastCharges case final charges? when charges > 0)
            OrderSummaryLine(
                label: s.feastOptionsTotal, value: price(charges)),
          if (hasFee)
            OrderSummaryLine(
              label: isPickup ? s.pickupFee : s.deliveryFee,
              value: isFreePickup ? s.freeFee : price(cart.totalCharges),
              valueColor: isFreePickup ? AppColors.forestGreen : null,
            ),
          if (discount != 0)
            OrderSummaryLine(label: s.discount, value: price(discount)),
        ],
        total: price(cart.grandTotal),
      ),
    );
  }
}

/// The cart lines, each with its image, quantity and price.
class MubadaraCheckoutReview extends StatelessWidget {
  const MubadaraCheckoutReview({
    super.key,
    required this.items,
    required this.currency,
  });

  final List<ItemDetails> items;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return MubadaraCheckoutSection(
      title: S.of(context).reviewYourOrder,
      child: Column(
        children: [
          for (final item in items) ...[
            MubadaraCheckoutReviewItem(item: item, currency: currency),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class MubadaraCheckoutReviewItem extends StatelessWidget {
  const MubadaraCheckoutReviewItem({
    super.key,
    required this.item,
    required this.currency,
    this.isMubadara = true,
    this.imageSize = 72,
  });

  final ItemDetails item;
  final String currency;
  final bool isMubadara;
  final double imageSize;

  @override
  Widget build(BuildContext context) {
    final image = item.additionalImages.firstOrNull?.image;
    final quantity = item.qtyInCart ?? 0;
    final feast = item.feast;
    return MubadaraCheckoutCard(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: image != null
                ? AppCachedNetworkImage(
                    imageUrl: image, width: imageSize, height: imageSize)
                : SizedBox.square(
                    dimension: imageSize,
                    child: const ColoredBox(color: AppColors.snowBlue)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isMubadara) ...[
                  const MubadaraTag(),
                  const SizedBox(height: 4),
                ],
                Text(
                    feast != null
                        ? S.of(context).feastItemName(item.websiteItemName)
                        : item.websiteItemName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bold14
                        .copyWith(color: AppColors.navyBlue)),
                const SizedBox(height: 3),
                if (feast != null) FeastLineDetails(feast: feast),
                Text(
                    [
                      for (final attribute
                          in item.websiteItemAttributes ?? const [])
                        '${attribute.attributeValue.valueTitle}',
                      '${S.of(context).quantity} ${quantity.toInt()}',
                    ].join(' · '),
                    style: AppTextStyles.medium12
                        .copyWith(color: AppColors.slateGray)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(formatPrice(item.lineTotal(quantity), currency, S.of(context)),
              style: AppTextStyles.heavy15.copyWith(color: AppColors.navyBlue)),
        ],
      ),
    );
  }
}
