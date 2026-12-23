import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../items/domain/item/item.dart';
import '../../../../items/presentation/item_card/stock_banner.dart';
import '../utils/mubadara_block_dimensions.dart';

/// White card of one Mubadara item: image with label, name, weight, price
/// and a "Book now" button. Tapping the card or the button opens the item.
class MubadaraBlockItemCard extends ConsumerWidget {
  const MubadaraBlockItemCard({
    super.key,
    required this.item,
    required this.width,
    this.attributionToken,
  });

  final Item item;
  final double width;
  final String? attributionToken;

  static const double _outOfStockOpacity = 0.55;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isInStock = item.inStock == 1;
    final borderRadius =
        BorderRadius.circular(MubadaraBlockDimensions.cardRadius);
    final VoidCallback? onTap = isInStock
        ? () => navigateToItemDetails(
              context: context,
              ref: ref,
              itemId: item.websiteItemId,
              itemType: item.websiteItemType,
              isMubadara: item.isMubadara,
              mubadaraId: item.mubadaraId,
              isFeastItem: item.isFeastItem,
              attributionToken: attributionToken,
            )
        : null;

    return SizedBox(
      width: width,
      child: Material(
        color: Colors.white,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Opacity(
            opacity: isInStock ? 1 : _outOfStockOpacity,
            child: Padding(
              padding:
                  const EdgeInsets.all(MubadaraBlockDimensions.cardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _MubadaraItemImage(
                    item: item,
                    height: width * MubadaraBlockDimensions.imageAspectRatio,
                  ),
                  const SizedBox(height: 10),
                  _MubadaraItemDetails(item: item),
                  const Spacer(),
                  const SizedBox(height: 10),
                  _MubadaraItemBookButton(onPressed: onTap),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MubadaraItemImage extends StatelessWidget {
  const _MubadaraItemImage({required this.item, required this.height});

  final Item item;
  final double height;

  static const double _labelInset = 8;

  @override
  Widget build(BuildContext context) {
    final imageUrl = item.websiteItemImage;
    return ClipRRect(
      borderRadius: BorderRadius.circular(MubadaraBlockDimensions.imageRadius),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imageUrl != null && imageUrl.isNotEmpty)
              AppCachedNetworkImage(imageUrl: imageUrl)
            else
              const ColoredBox(color: AppColors.iceBlue),
            if (item.inStock == 1)
              PositionedDirectional(
                top: _labelInset,
                end: _labelInset,
                child: _MubadaraItemLabel(item: item),
              )
            else
              const PositionedDirectional(
                top: _labelInset,
                start: 0,
                child: StockBanner(fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }
}

/// Green pill on the image. Uses the item's product label tag when the API
/// sends one.
class _MubadaraItemLabel extends StatelessWidget {
  const _MubadaraItemLabel({required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    final tag = item.tags.where((tag) => tag.productLabel == 1).firstOrNull;
    final tagColor = tag?.color;
    // TODO(mubadara): mock label, shown when the item has no product label tag.
    final text = tag?.title ?? S.of(context).mubadaraSubsidized;
    final color =
        tagColor != null ? AppColors.hexToColor(tagColor) : AppColors.yellowGreen;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: AppTextStyles.bold12.copyWith(color: Colors.white)),
    );
  }
}

class _MubadaraItemDetails extends StatelessWidget {
  const _MubadaraItemDetails({required this.item});

  final Item item;

  // TODO(mubadara): mock weight range, the API has no weight for the item.
  static const String _mockMinWeight = '12';
  static const String _mockMaxWeight = '14';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.websiteItemShortName ?? item.websiteItemName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bold15.copyWith(color: AppColors.navyBlue),
          ),
          const SizedBox(height: 4),
          // TODO(mubadara): mock weight range, the API has no weight for the item.
          Text(
            S.of(context).mubadaraWeightRange(_mockMinWeight, _mockMaxWeight),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.medium12.copyWith(color: AppColors.slateGray),
          ),
          const SizedBox(height: 8),
          _MubadaraItemPrice(item: item),
        ],
      ),
    );
  }
}

class _MubadaraItemPrice extends StatelessWidget {
  const _MubadaraItemPrice({required this.item});

  final Item item;

  static const String _qatariRiyalCode = 'QAR';
  static final NumberFormat _priceFormat = NumberFormat('#,##0.##', 'en');

  @override
  Widget build(BuildContext context) {
    final price = item.price;
    final currency = price.currency == _qatariRiyalCode
        ? S.of(context).qar
        : price.currency;

    return Wrap(
      spacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          '${_priceFormat.format(price.discountedPrice)} $currency',
          style: AppTextStyles.bold18.copyWith(color: AppColors.navyBlue),
        ),
        if (price.discountAmount > 0)
          Text(
            _priceFormat.format(price.websiteItemPrice),
            style: AppTextStyles.medium12.copyWith(
              color: AppColors.slateGray,
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}

class _MubadaraItemBookButton extends StatelessWidget {
  const _MubadaraItemBookButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MubadaraBlockDimensions.buttonHeight,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.navyBlue,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.navyBlue,
          disabledForegroundColor: Colors.white,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(MubadaraBlockDimensions.imageRadius),
          ),
        ),
        // Style on the Text (not the button) so it keeps the theme font.
        child: Text(S.of(context).mubadaraBookNow, style: AppTextStyles.bold14),
      ),
    );
  }
}
