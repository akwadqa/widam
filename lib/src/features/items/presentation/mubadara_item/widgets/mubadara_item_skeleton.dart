import 'package:flutter/material.dart';

import '../../../../../common_widgets/app_shimmer.dart';
import 'mubadara_item_header.dart';

/// The page's shape while the item loads.
class MubadaraItemSkeleton extends StatelessWidget {
  const MubadaraItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
          16, MediaQuery.paddingOf(context).top + 12, 16, 16),
      child: const AppShimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSkeletonBox(width: 44, height: 44),
            SizedBox(height: 9),
            AppSkeletonBox(
                width: double.infinity,
                height: MubadaraItemHeader.imageHeight,
                radius: MubadaraItemHeader.imageRadius),
            SizedBox(height: 52),
            AppSkeletonBox(width: 200, height: 24),
            SizedBox(height: 10),
            AppSkeletonBox(width: 120, height: 14),
            SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppSkeletonBox(width: 130, height: 28),
                AppSkeletonBox(width: 119, height: 44, radius: 14),
              ],
            ),
            SizedBox(height: 24),
            Row(
              spacing: 10,
              children: [
                Expanded(child: AppSkeletonBox(height: 140, radius: 18)),
                Expanded(child: AppSkeletonBox(height: 140, radius: 18)),
                Expanded(child: AppSkeletonBox(height: 140, radius: 18)),
              ],
            ),
            SizedBox(height: 24),
            AppSkeletonBox(width: double.infinity, height: 130, radius: 22),
          ],
        ),
      ),
    );
  }
}
