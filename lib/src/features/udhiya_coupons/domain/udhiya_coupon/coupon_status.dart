enum CouponStatus {
  active('Active'),
  delivered('Delivered'),
  inactive('Inactive'),
  noShow('No-show');

  const CouponStatus(this.apiValue);
  final String apiValue;

  static CouponStatus? fromApi(String? value) {
    for (final status in values) {
      if (status.apiValue == value) return status;
    }
    return null;
  }
}

/// The `coupon_type` of a Mubadara pickup coupon.
const String mubadaraPickupCouponType = 'Mubadara Pickup';
