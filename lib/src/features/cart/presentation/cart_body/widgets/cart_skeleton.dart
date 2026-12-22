import 'package:flutter/material.dart';

import '../../../../../common_widgets/app_shimmer.dart';

/// Placeholder for the cart lines and summary while the cart loads.
class CartSkeleton extends StatelessWidget {
  const CartSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: AppShimmer(
        child: Column(
          children: [
            AppSkeletonBox(height: 114, radius: 20),
            SizedBox(height: 12),
            AppSkeletonBox(height: 114, radius: 20),
            SizedBox(height: 20),
            AppSkeletonBox(height: 170, radius: 20),
          ],
        ),
      ),
    );
  }
}
