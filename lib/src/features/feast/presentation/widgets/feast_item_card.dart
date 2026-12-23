import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/app_cached_network_image.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/amount_format.dart';
import '../../../items/domain/item/item.dart';
import '../../../items/presentation/item_card/stock_banner.dart';
import '../utils/open_feast_item.dart';
import 'feast_tag.dart';

/// A feast lamb in the category grid. It opens the kitchens, since a feast
/// can't be added from the list.
class FeastItemCard extends StatelessWidget {
  const FeastItemCard({super.key, required this.item});

  final Item item;

  static const double _outOfStockOpacity = 0.5;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final image = item.websiteItemImage;
    final isInStock = item.inStock == 1;
    return Stack(
      children: [
        Opacity(
          opacity: isInStock ? 1 : _outOfStockOpacity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.navyBlue.withValues(alpha: 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: isInStock
                    ? () => openFeastItem(context, itemId: item.websiteItemId)
                    : null,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (image != null)
                                AppCachedNetworkImage(imageUrl: image)
                              else
                                const ColoredBox(color: AppColors.snowBlue),
                              const PositionedDirectional(
                                  top: 6, start: 6, child: FeastTag()),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.websiteItemShortName ?? item.websiteItemName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bold13
                            .copyWith(color: AppColors.navyBlue, height: 1.3),
                      ),
                      const SizedBox(height: 6),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text.rich(
                          TextSpan(
                            text: '${s.priceFrom} ',
                            style: AppTextStyles.medium11
                                .copyWith(color: AppColors.slateGray),
                            children: [
                              TextSpan(
                                text: formatPrice(item.price.discountedPrice,
                                    item.price.currency, s),
                                style: AppTextStyles.heavy15
                                    .copyWith(color: AppColors.navyBlue),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (!isInStock) const Positioned(top: 12, child: StockBanner()),
      ],
    );
  }
}
