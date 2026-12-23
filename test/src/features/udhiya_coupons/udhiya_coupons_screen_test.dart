import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/features/udhiya_coupons/data/udhiya_coupons_repository.dart';
import 'package:widam/src/features/udhiya_coupons/domain/udhiya_coupon/udhiya_coupon.dart';
import 'package:widam/src/features/udhiya_coupons/domain/udhiya_coupon_details/udhiya_coupon_details.dart';
import 'package:widam/src/features/udhiya_coupons/presentation/udhiya_coupon_details_screen/udhiya_coupon_details_screen.dart';
import 'package:widam/src/features/udhiya_coupons/presentation/udhiya_coupons_screen/udhiya_coupons_screen.dart';

const _qrPng =
    'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==';

/// The coupons as the server sends them.
const _pickupCoupon = <String, dynamic>{
  'coupon_id': 'CPN-02688',
  'status': 'Active',
  'sales_invoice': null,
  'qr_code': null,
  'pickup_details': {
    'pickup_point': 'DEMO Pickup-1',
    'coordinates': {'latitude': '25.1', 'longitude': '51.5'},
    'pickup_date': {
      'date': '2026-12-24',
      'date_formatted': 'Tomorrow, 24 December',
    },
    'pickup_time_slot': {
      'time_slot_id': 'TS-00158',
      'time_formatted': '09:00 AM - 06:00 PM',
    },
  },
  'coupon_items': [
    {'item_name': 'Somali Lamb', 'qty': 1.0, 'rate': 1050.0},
  ],
  'total_price': 1050.0,
  'coupon_type': 'Mubadara Pickup',
  'collector': {'type': 'Myself', 'name': null, 'qid': null},
  'qr_code_data_uri': _qrPng,
};

/// An Udhiyah coupon whose order has no slot.
const _couponWithoutSlot = <String, dynamic>{
  'coupon_id': 'CPN-02682',
  'status': 'Active',
  'sales_invoice': null,
  'qr_code': null,
  'pickup_details': {
    'pickup_point': 'Al-Wakra',
    'coordinates': {'latitude': '25.1', 'longitude': '51.5'},
    'pickup_date': {'date': null, 'date_formatted': null},
    'pickup_time_slot': {'time_slot_id': null, 'time_formatted': null},
  },
  'coupon_items': <dynamic>[],
  'total_price': 0,
};

Future<void> _pump(WidgetTester tester, Widget screen) async {
  await tester.pumpWidget(ProviderScope(
    overrides: [
      udhiyaCouponsProvider.overrideWith((ref) => [
            UdhiyaCoupon.fromJson(_pickupCoupon),
            UdhiyaCoupon.fromJson(_couponWithoutSlot),
          ]),
      udhiyaCouponDetailsProvider('CPN-02688')
          .overrideWith((ref) => UdhiyaCouponDetails.fromJson(_pickupCoupon)),
      udhiyaCouponDetailsProvider('CPN-02682').overrideWith(
          (ref) => UdhiyaCouponDetails.fromJson(_couponWithoutSlot)),
    ],
    child: MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: screen,
    ),
  ));
  await tester.pump();
}

void main() {
  testWidgets('a coupon without a slot does not break the list',
      (tester) async {
    await _pump(tester, const UdhiyaCouponsScreen());

    expect(find.textContaining('CPN-02688'), findsOneWidget);
    expect(find.text('09:00 AM - 06:00 PM'), findsOneWidget);
    expect(find.textContaining('CPN-02682'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a pickup coupon shows its QR and slot', (tester) async {
    await _pump(tester, const UdhiyaCouponDetailsScreen(couponId: 'CPN-02688'));

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('09:00 AM - 06:00 PM'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the details leave out a missing date and slot', (tester) async {
    await _pump(tester, const UdhiyaCouponDetailsScreen(couponId: 'CPN-02682'));

    expect(find.text('Al-Wakra'), findsOneWidget);
    expect(find.text(S.current.pickupDate), findsNothing);
    expect(find.text(S.current.pickupTime), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
