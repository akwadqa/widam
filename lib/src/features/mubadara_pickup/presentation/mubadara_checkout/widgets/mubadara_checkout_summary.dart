import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/domain/cart/cart.dart';
import '../../../../items/domain/item_details/item_details.dart';
import 'mubadara_checkout_section.dart';

String _amount(num value, String currency) =>
    '${value.toStringAsFixed(2)} $currency';

/// Cart total, delivery or pickup fee, discount and grand total.
class MubadaraCheckoutSummary extends StatelessWidget {
  const MubadaraCheckoutSummary({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final isPickup = cart.fulfilment?.isPickup ?? false;
    final discount = cart.totalDiscountAmount ?? 0;
    final isFeeFree = cart.totalCharges == 0;
    return MubadaraCheckoutSection(
      title: S.of(context).orderSummary,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.snowBlue,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.solitudeBlue),
        ),
        child: Column(
          children: [
            _SummaryRow(
              label: S.of(context).cartTotal,
              value: _amount(cart.total, cart.currency),
            ),
            const SizedBox(height: 12),
            _SummaryRow(
              label: isPickup ? S.of(context).pickupFee : S.of(context).deliveryFee,
              value: isPickup && isFeeFree
                  ? S.of(context).freeFee
                  : _amount(cart.totalCharges, cart.currency),
              valueColor:
                  isPickup && isFeeFree ? AppColors.forestGreen : null,
            ),
            if (discount != 0) ...[
              const SizedBox(height: 12),
              _SummaryRow(
                label: S.of(context).discount,
                value: _amount(discount, cart.currency),
              ),
            ],
            const SizedBox(height: 12),
            const Divider(height: 1, color: AppColors.borderGray),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(S.of(context).total,
                      style: AppTextStyles.heavy18
                          .copyWith(color: AppColors.navyBlue)),
                ),
                Text(_amount(cart.grandTotal, cart.currency),
                    style: AppTextStyles.heavy18
                        .copyWith(color: AppColors.navyBlue)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label,
              style: AppTextStyles.medium13.copyWith(color: AppColors.slateGray)),
        ),
        Text(value,
            style: AppTextStyles.bold14
                .copyWith(color: valueColor ?? AppColors.navyBlue)),
      ],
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
            _ReviewItem(item: item, currency: currency),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem({required this.item, required this.currency});

  final ItemDetails item;
  final String currency;

  static const double _imageSize = 72;

  @override
  Widget build(BuildContext context) {
    final image = item.additionalImages.firstOrNull?.image;
    final quantity = item.qtyInCart ?? 0;
    return MubadaraCheckoutCard(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: image != null
                ? AppCachedNetworkImage(
                    imageUrl: image, width: _imageSize, height: _imageSize)
                : const SizedBox.square(
                    dimension: _imageSize,
                    child: ColoredBox(color: AppColors.snowBlue)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.crimson,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(S.of(context).mubadaraTag,
                      style:
                          AppTextStyles.bold10.copyWith(color: Colors.white)),
                ),
                const SizedBox(height: 3),
                Text(item.websiteItemName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bold14
                        .copyWith(color: AppColors.navyBlue)),
                const SizedBox(height: 3),
                Text('${S.of(context).quantity} ${quantity.toInt()}',
                    style: AppTextStyles.medium12
                        .copyWith(color: AppColors.slateGray)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(_amount(item.price.discountedPrice * quantity, currency),
              style: AppTextStyles.heavy15.copyWith(color: AppColors.navyBlue)),
        ],
      ),
    );
  }
}
