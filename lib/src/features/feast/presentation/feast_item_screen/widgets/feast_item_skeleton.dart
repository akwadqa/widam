import 'package:flutter/material.dart';

import '../../../../../common_widgets/app_shimmer.dart';
import 'feast_item_header.dart';

/// The page's shape while the lamb loads.
class FeastItemSkeleton extends StatelessWidget {
  const FeastItemSkeleton({super.key});

  static const int _sectionCount = 2;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: AppShimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSkeletonBox(
                width: double.infinity,
                height: FeastItemHeader.height,
                radius: 0),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  const AppSkeletonBox(width: 150, height: 26),
                  const AppSkeletonBox(width: 220, height: 22),
                  const AppSkeletonBox(width: 130, height: 22),
                  for (var i = 0; i < _sectionCount; i++) ...[
                    const AppSkeletonBox(width: 160, height: 22),
                    const Row(
                      spacing: 8,
                      children: [
                        Expanded(child: AppSkeletonBox(height: 140, radius: 12)),
                        Expanded(child: AppSkeletonBox(height: 140, radius: 12)),
                        Expanded(child: AppSkeletonBox(height: 140, radius: 12)),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
