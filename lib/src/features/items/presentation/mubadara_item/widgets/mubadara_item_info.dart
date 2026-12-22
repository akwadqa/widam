import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/small_red_container.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../domain/item_details/item_details.dart';
import '../../item_details/item_details_body/quantity_form_field.dart';
import '../utils/mubadara_item_details_x.dart';

/// Name, unit, price and quantity.
class MubadaraItemInfo extends StatelessWidget {
  const MubadaraItemInfo({super.key, required this.item});

  final ItemDetails item;

  @override
  Widget build(BuildContext context) {
    final price = item.price;
    final discountTitle = price.discountTitle;
    final hasDiscount = price.discountAmount > 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(item.websiteItemName.trim(),
            style: AppTextStyles.bold21
                .copyWith(color: AppColors.navyBlue, height: 1.35)),
        const SizedBox(height: 6),
        Text(item.stockUom,
            style: AppTextStyles.medium13.copyWith(color: AppColors.slateGray)),
        const SizedBox(height: 12),
        if (hasDiscount && discountTitle != null) ...[
          SmallRedContainer(text: discountTitle),
          const SizedBox(height: 6),
        ],
        Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text.rich(
                    TextSpan(
                      text: formatMubadaraAmount(price.discountedPrice),
                      children: [
                        TextSpan(
                          text: ' ${item.currencyLabel(S.of(context))}',
                          style: AppTextStyles.bold15,
                        ),
                      ],
                    ),
                    style: AppTextStyles.heavy24
                        .copyWith(color: AppColors.navyBlue),
                  ),
                  if (hasDiscount)
                    Text(
                      formatMubadaraAmount(price.websiteItemPrice),
                      style: AppTextStyles.medium13.copyWith(
                        color: AppColors.slateGray,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            _QuantityStepper(
                minQty: item.minQty.toInt(), maxQty: item.maxQty.toInt()),
          ],
        ),
      ],
    );
  }
}

class _QuantityStepper extends ConsumerWidget {
  const _QuantityStepper({required this.minQty, required this.maxQty});

  final int minQty;
  final int maxQty;

  static const double _height = 44;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quantity = ref.watch(quantityProvider);
    void changeBy(int step) =>
        ref.read(quantityProvider.notifier).update((state) => state + step);
    return Container(
      height: _height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.navyBlue, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepButton(
            icon: Icons.remove_rounded,
            tooltip: S.of(context).decreaseQuantity,
            onPressed: quantity > minQty ? () => changeBy(-1) : null,
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 28),
            child: Text('$quantity',
                textAlign: TextAlign.center,
                style:
                    AppTextStyles.bold17.copyWith(color: AppColors.navyBlue)),
          ),
          _StepButton(
            icon: Icons.add_rounded,
            tooltip: S.of(context).increaseQuantity,
            onPressed: quantity < maxQty ? () => changeBy(1) : null,
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton(
      {required this.icon, required this.tooltip, required this.onPressed});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 44, height: 44),
      icon: Icon(icon, size: 20),
      color: AppColors.navyBlue,
      disabledColor: AppColors.periwinkleGray,
    );
  }
}
