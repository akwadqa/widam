import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/features/checkout/domain/order/order.dart';
import 'package:widam/src/features/checkout/domain/order_delivery_summary.dart';
import 'package:widam/src/features/checkout/presentation/ordered_successfully_screen/ordered_successfully_screen.dart';
import 'package:widam/src/features/items/domain/item/item.dart';
import 'package:widam/src/features/items/presentation/item_card/item_card.dart';
import 'package:widam/src/features/mubadara_pickup/domain/mubadara_pickup_summary.dart';
import 'package:widam/src/features/auth/application/user_data_provider.dart';
import 'package:widam/src/features/cart/domain/cart/cart.dart';
import 'package:widam/src/features/cart/presentation/cart_body/cart_controller.dart';
import 'package:widam/src/global_providers/global_providers.dart';

Order _order(String id) => Order.fromJson({
      'order_id': id,
      'website_items': <dynamic>[],
      'sub_total': 29.0,
      'delivery_charges': 10.0,
      'grand_total': 39.0,
      'currency': 'QAR',
    });

const _delivery = OrderDeliverySummary(
  isMubadara: false,
  address: 'Home · 74، 904، قطر',
  slots: [(title: 'Normal', slot: 'غدا, 23 ديسمبر · 11:00 ص - 06:00 م')],
);

class _EmptyCart extends CartController {
  @override
  Future<Cart?> build() async => null;
}


class _FakeUserData extends UserData {
  @override
  ({String token, String id, String fullName, String customerId})? build() =>
      (token: '', id: '', fullName: '', customerId: '');
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(360, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ProviderScope(
    retry: (_, __) => null,
    overrides: [
      userDataProvider.overrideWith(_FakeUserData.new),
      cartControllerProvider.overrideWith(_EmptyCart.new),
      canVibrateProvider.overrideWithValue(const AsyncData(false)),
    ],
    child: MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: child,
    ),
  ));
  await tester.pump();
}

void main() {
  testWidgets('a delivery order shows its address, slot and amounts',
      (tester) async {
    await _pump(
        tester,
        OrderedSuccessfullyScreen(
            order: _order('SO-1'), deliverySummary: _delivery));

    expect(find.text('تم تأكيد طلبك'), findsOneWidget);
    expect(find.textContaining('SO-1', findRichText: true), findsOneWidget);
    expect(find.text('تفاصيل التوصيل'), findsOneWidget);
    expect(find.text('Home · 74، 904، قطر'), findsOneWidget);
    expect(find.text('الموعد'), findsOneWidget);
    expect(find.text('39.00 ر.ق'), findsOneWidget);
    expect(find.text('مبادرة'), findsNothing);
    expect(find.text('تتبع الطلب'), findsOneWidget);
    expect(find.text('العودة للرئيسية'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a split order lists every number', (tester) async {
    await _pump(
        tester,
        OrderedSuccessfullyScreen(
            order: _order('SO-1, SO-2'), deliverySummary: _delivery));

    expect(find.text('SO-1'), findsOneWidget);
    expect(find.text('SO-2'), findsOneWidget);
    expect(find.text('تم تقسيم مشترياتك إلى 2 طلبات'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a pickup order shows the pickup details', (tester) async {
    await _pump(
        tester,
        OrderedSuccessfullyScreen(
            order: _order('SO-1'),
            pickupSummary: const MubadaraPickupSummary(
                pickupPointName: 'المقصب',
                dateFormatted: 'غدا',
                timeFormatted: '11:00',
                collector: null)));

    expect(find.text('المقصب'), findsOneWidget);
    expect(find.text('عرض رمز الاستلام'), findsOneWidget);
    expect(find.text('تفاصيل التوصيل'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the quantity button stays inside a narrow card while loading',
      (tester) async {
    final item = Item.fromJson({
      'website_item_id': 'A',
      'website_item_name': 'منتج',
      'stock_uom': 'قطعة',
      'in_stock': 1,
      'price': {
        'website_item_price': 29.0,
        'discount_percent': 0.0,
        'discount_amount': 0.0,
        'discounted_price': 29.0,
        'currency': 'QAR',
      },
    });
    await _pump(
        tester,
        Scaffold(
            body: Center(
                child: SizedBox(
                    width: 151, height: 300, child: ItemCard(item: item)))));

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
  });
}
