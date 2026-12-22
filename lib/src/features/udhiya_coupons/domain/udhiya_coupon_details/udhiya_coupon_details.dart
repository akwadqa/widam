import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
import '../udhiya_coupon/coupon_status.dart';
import '../udhiya_coupon/pickup_details.dart';
import 'coupon_item.dart';

part 'udhiya_coupon_details.freezed.dart';
part 'udhiya_coupon_details.g.dart';

@freezed
abstract class UdhiyaCouponDetails with _$UdhiyaCouponDetails {
  const UdhiyaCouponDetails._();

  factory UdhiyaCouponDetails({
    required String couponId,
    required String status,
    required String? salesInvoice,
    required String? qrCode,
    required PickupDetails pickupDetails,
    required List<CouponItem>? couponItems,
    required String? couponType,
    required FulfilmentCollector? collector,
    required String? qrCodeDataUri,
  }) = _UdhiyaCouponDetails;

  factory UdhiyaCouponDetails.fromJson(Map<String, dynamic> json) =>
      _$UdhiyaCouponDetailsFromJson(json);

  CouponStatus? get couponStatus => CouponStatus.fromApi(status);

  bool get isMubadaraPickup => couponType == mubadaraPickupCouponType;
}
