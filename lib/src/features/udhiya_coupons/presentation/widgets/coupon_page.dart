import 'package:flutter/material.dart';

import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_header.dart';

/// Page of the coupon screens: the light-blue header of the cart and the
/// checkout over the [child].
class CouponPage extends StatelessWidget {
  const CouponPage({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const MubadaraCheckoutHeaderBackground(),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: MubadaraCheckoutHeader(title: title),
                ),
                const SizedBox(height: 10),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
