import 'package:flutter/material.dart';

import '../../../../common_widgets/app_shimmer.dart';

/// Placeholder for the address, slots and payment while the cart loads.
class CheckoutSkeleton extends StatelessWidget {
  const CheckoutSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppShimmer(
      child: Column(
        children: [
          AppSkeletonBox(height: 96, radius: 20),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: AppSkeletonBox(height: 62, radius: 16)),
              SizedBox(width: 8),
              Expanded(child: AppSkeletonBox(height: 62, radius: 16)),
              SizedBox(width: 8),
              Expanded(child: AppSkeletonBox(height: 62, radius: 16)),
            ],
          ),
          SizedBox(height: 24),
          AppSkeletonBox(height: 64, radius: 18),
          SizedBox(height: 24),
          AppSkeletonBox(height: 170, radius: 20),
        ],
      ),
    );
  }
}
