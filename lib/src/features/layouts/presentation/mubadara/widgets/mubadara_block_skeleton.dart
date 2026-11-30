import 'package:flutter/material.dart';

import '../../../../../common_widgets/app_shimmer.dart';
import '../utils/mubadara_block_dimensions.dart';
import 'mubadara_block_items_list.dart';

/// Loading placeholder for the items of a dynamic Mubadara block. Same
/// layout as the loaded cards: image, name, weight, price and button.
class MubadaraBlockSkeleton extends StatelessWidget {
  const MubadaraBlockSkeleton({super.key});

  static const int _cardsCount = 2;

  @override
  Widget build(BuildContext context) {
    return MubadaraBlockHorizontalRow(
      itemsCount: _cardsCount,
      itemBuilder: (index, cardWidth) => _SkeletonCard(width: cardWidth),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(MubadaraBlockDimensions.cardPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(MubadaraBlockDimensions.cardRadius),
      ),
      child: AppShimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSkeletonBox(
              height: width * MubadaraBlockDimensions.imageAspectRatio,
              radius: MubadaraBlockDimensions.imageRadius,
            ),
            const SizedBox(height: 12),
            AppSkeletonBox(width: width * 0.6, height: 14),
            const SizedBox(height: 8),
            AppSkeletonBox(width: width * 0.4, height: 10),
            const SizedBox(height: 12),
            AppSkeletonBox(width: width * 0.35, height: 16),
            const SizedBox(height: 12),
            const AppSkeletonBox(
              height: MubadaraBlockDimensions.buttonHeight,
              radius: MubadaraBlockDimensions.imageRadius,
            ),
          ],
        ),
      ),
    );
  }
}
