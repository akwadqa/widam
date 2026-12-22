import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
import 'coupon_status.dart';
import 'pickup_details.dart';

part 'udhiya_coupon.freezed.dart';
part 'udhiya_coupon.g.dart';

/// An Udhiyah coupon or a Mubadara pickup coupon.
///
/// Pickup coupons have no [qrCode] file: their QR comes as a PNG data URI in
/// [qrCodeDataUri], sent only to the owner while the coupon is active.
@freezed
abstract class UdhiyaCoupon with _$UdhiyaCoupon {
  const UdhiyaCoupon._();

  factory UdhiyaCoupon({
    required String couponId,
    required String status,
    required String? salesInvoice,
    required String? qrCode,
    required PickupDetails pickupDetails,
    required String? couponType,
    required FulfilmentCollector? collector,
    required String? qrCodeDataUri,
  }) = _UdhiyaCoupon;

  factory UdhiyaCoupon.fromJson(Map<String, dynamic> json) =>
      _$UdhiyaCouponFromJson(json);

  CouponStatus? get couponStatus => CouponStatus.fromApi(status);
}
