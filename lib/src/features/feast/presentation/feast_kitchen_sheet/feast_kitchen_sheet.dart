import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/app_cached_network_image.dart';
import '../../../../common_widgets/app_shimmer.dart';
import '../../../../common_widgets/banner/app_banner.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../items/domain/item_details/item_details.dart';
import '../feast_item_details_provider.dart';
import '../widgets/feast_sheet.dart';
import 'feast_kitchen_tile.dart';

/// Returns the id of the chosen kitchen, or `null` when the sheet was closed.
Future<String?> showFeastKitchenSheet(BuildContext context,
        {required String itemId}) =>
    showFeastSheet<String>(
        context: context, child: FeastKitchenSheet(itemId: itemId));

/// The kitchens that cook the lamb, each with its dishes and lowest price.
class FeastKitchenSheet extends ConsumerWidget {
  const FeastKitchenSheet({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(feastItemDetailsProvider(itemId)).when(
          data: (item) => _Kitchens(item: item),
          error: (error, stackTrace) =>
              AppBanner(message: error.toString(), stackTrace: stackTrace),
          loading: () => const _KitchensSkeleton(),
        );
  }
}

class _Kitchens extends StatelessWidget {
  const _Kitchens({required this.item});

  final ItemDetails item;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final kitchens = item.feastOptions?.kitchens ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        _SheetTitle(item: item),
        for (final kitchen in kitchens)
          FeastKitchenTile(
            kitchen: kitchen,
            basePrice: item.price.discountedPrice,
            currency: item.price.currency,
            onTap: () => Navigator.of(context).pop(kitchen.kitchenId),
          ),
        Text(
          kitchens.isEmpty ? s.noFeastKitchens : s.chooseKitchenHint,
          textAlign: TextAlign.center,
          style: AppTextStyles.medium11.copyWith(color: AppColors.slateGray),
        ),
      ],
    );
  }
}

class _SheetTitle extends StatelessWidget {
  const _SheetTitle({required this.item});

  final ItemDetails item;

  static const double _imageSize = 48;

  @override
  Widget build(BuildContext context) {
    final image = item.additionalImages.firstOrNull?.image;
    return Row(
      children: [
        if (image != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AppCachedNetworkImage(
                imageUrl: image, width: _imageSize, height: _imageSize),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).chooseKitchen,
                  style: AppTextStyles.heavy18
                      .copyWith(color: AppColors.navyBlue)),
              Text(item.websiteItemName,
                  style: AppTextStyles.medium12
                      .copyWith(color: AppColors.slateGray)),
            ],
          ),
        ),
      ],
    );
  }
}

class _KitchensSkeleton extends StatelessWidget {
  const _KitchensSkeleton();

  static const int _tileCount = 3;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          const Row(
            spacing: 10,
            children: [
              AppSkeletonBox(width: 48, height: 48, radius: 12),
              AppSkeletonBox(width: 140, height: 20),
            ],
          ),
          for (var i = 0; i < _tileCount; i++)
            const AppSkeletonBox(height: 70, radius: 16),
        ],
      ),
    );
  }
}
