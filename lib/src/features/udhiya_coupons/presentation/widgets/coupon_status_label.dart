import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../domain/udhiya_coupon/coupon_status.dart';

/// A coupon's status in the app's language, coloured by how it stands.
class CouponStatusLabel extends StatelessWidget {
  const CouponStatusLabel({super.key, required this.status});

  /// The coupon's `status` as the API sends it.
  final String status;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final couponStatus = CouponStatus.fromApi(status);
    final label = switch (couponStatus) {
      CouponStatus.active => s.couponStatusActive,
      CouponStatus.delivered => s.couponStatusDelivered,
      CouponStatus.inactive => s.couponStatusInactive,
      CouponStatus.noShow => s.couponStatusNoShow,
      null => status,
    };
    final color = switch (couponStatus) {
      CouponStatus.active => AppColors.forestGreen,
      CouponStatus.delivered => AppColors.navyBlue,
      CouponStatus.noShow => AppColors.crimson,
      CouponStatus.inactive || null => AppColors.steelGray,
    };
    return Text(label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold));
  }
}
