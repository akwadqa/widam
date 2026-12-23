import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/common_widgets/banner/app_banner.dart';
import 'package:widam/src/common_widgets/fade_circle_loading_indicator.dart';
import 'package:widam/src/theme/app_colors.dart';

import '../../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
import '../../data/udhiya_coupons_repository.dart';
import '../widgets/coupon_page.dart';
import '../widgets/coupon_qr_image.dart';
import '../widgets/coupon_status_label.dart';

@RoutePage()
class UdhiyaCouponDetailsScreen extends StatelessWidget {
  const UdhiyaCouponDetailsScreen({super.key, required this.couponId});

  final String couponId;

  @override
  Widget build(BuildContext context) {
    return CouponPage(
      title: S.of(context).couponDetails,
      child: Center(
        child: Consumer(
          builder: (context, ref, child) {
            final couponDetailsAsync =
                ref.watch(udhiyaCouponDetailsProvider(couponId));
            return couponDetailsAsync.when(
              data: (coupon) {
                final coordinates = coupon.pickupDetails.coordinates;
                final latitude = double.tryParse(coordinates?.latitude ?? '');
                final longitude =
                    double.tryParse(coordinates?.longitude ?? '');
                final pickupPoint = coupon.pickupDetails.pickupPoint;
                final pickupDate = coupon.pickupDetails.pickupDate?.date;
                final pickupTime =
                    coupon.pickupDetails.pickupTimeSlot?.timeFormatted;
                final hasQr =
                    coupon.qrCodeDataUri != null || coupon.qrCode != null;
                final collector = coupon.collector;
                final collectorName = collector?.name;
                final collectorQid = collector?.qid;
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        '${S.of(context).couponNo} ${coupon.couponId}',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBlue,
                            fontSize: 20),
                      ),
                      const SizedBox(height: 6),
                      CouponStatusLabel(status: coupon.status),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          !hasQr
                              ? S.of(context).qrUnavailable
                              : coupon.isMubadaraPickup
                                  ? S.of(context).pickupQrMsg
                                  : S.of(context).scanCodeMsg,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (hasQr)
                        CouponQrImage(
                          qrCode: coupon.qrCode,
                          qrCodeDataUri: coupon.qrCodeDataUri,
                          size: 220,
                        ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsetsDirectional.only(start: 10),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            S.of(context).pickupDetails,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                                fontSize: 16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        color: AppColors.brightGray,
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (pickupPoint != null)
                              _InfoRow(
                                label: S.of(context).pickupLocation,
                                value: pickupPoint,
                              ),
                            if (pickupDate != null) ...[
                              const SizedBox(height: 10),
                              _InfoRow(
                                label: S.of(context).pickupDate,
                                value: pickupDate,
                              ),
                            ],
                            if (pickupTime != null) ...[
                              const SizedBox(height: 10),
                              _InfoRow(
                                label: S.of(context).pickupTime,
                                value: pickupTime,
                              ),
                            ],
                            if (collector?.collectorType case final type?) ...[
                              const SizedBox(height: 10),
                              _InfoRow(
                                label: S.of(context).collectorLabel,
                                value: switch (type) {
                                  CollectorType.myself =>
                                    S.of(context).collectorMe,
                                  CollectorType.someoneElse => collectorName ??
                                      S.of(context).collectorSomeoneElse,
                                },
                              ),
                              if (type == CollectorType.someoneElse &&
                                  collectorQid != null) ...[
                                const SizedBox(height: 10),
                                _InfoRow(
                                  label: S.of(context).idNumberLabel,
                                  value: collectorQid,
                                ),
                              ],
                            ],
                            if (latitude != null && longitude != null) ...[
                              const SizedBox(height: 10),
                              Center(
                                child: ElevatedButton(
                                    onPressed: () => _launchMap(latitude,
                                        longitude, pickupPoint ?? ''),
                                    child: Text(S.of(context).goToLocation)),
                              ),
                            ],
                            const SizedBox(height: 10),
                            const Divider(color: Colors.black),
                            const SizedBox(height: 10),
                            Text(S.of(context).couponItems,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontSize: 16)),
                            const SizedBox(height: 20),
                            ...(coupon.couponItems ?? const []).map((item) => Row(
                                  children: [
                                    Flexible(
                                      flex:3,
                                      child: Text(item.itemName,
                                          softWrap: true,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                      
                                              color: Colors.black,
                                      
                                          )),
                                    ),
                                    const Spacer(),
                                    Text(item.qty.toString(),
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w500)),
                                  ],
                                )),
                            const SizedBox(height: 20),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
              error: (error, st) =>
                  AppBanner(message: error.toString(), stackTrace: st),
              loading: () => const FadeCircleLoadingIndicator(),
            );
          },
        ),
      ),
    );
  }

  Future<void> _launchMap(
      double latitude, double longitude, String title) async {
    final availableMaps = await MapLauncher.installedMaps;
    final map = availableMaps.firstOrNull;
    if (map == null) return;
    await map.showMarker(
      coords: Coords(latitude, longitude),
      title: title,
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          label,
          style: const TextStyle(
              fontWeight: FontWeight.w500, fontSize: 14, color: Colors.black),
        ),
        const Spacer(),
        Flexible(
          flex: 2,
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
        ),
      ],
    );
  }
}
