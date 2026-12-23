import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/common_widgets/forward_submit_button.dart';
import 'package:widam/src/features/auth/application/user_data_provider.dart';
import 'package:widam/src/features/cart/domain/cart/cart.dart';
import 'package:widam/src/features/cart/presentation/cart_body/cart_body.dart';
import 'package:widam/src/features/cart/presentation/cart_body/cart_controller.dart';
import 'package:widam/src/features/checkout/presentation/checkout_body/checkout_body.dart';
import 'package:widam/src/features/feast/presentation/cart_conflict_sheet/cart_conflict_sheet.dart';
import 'package:widam/src/features/feast/presentation/feast_cart_item/feast_cart_item.dart';
import 'package:widam/src/features/feast/presentation/feast_item_details_provider.dart';
import 'package:widam/src/features/feast/presentation/feast_item_screen/feast_item_screen.dart';
import 'package:widam/src/features/feast/presentation/feast_kitchen_sheet/feast_kitchen_sheet.dart';
import 'package:widam/src/features/feast/presentation/feast_order_details/feast_order_details_body.dart';
import 'package:widam/src/features/feast/presentation/widgets/feast_primary_button.dart';
import 'package:widam/src/features/recommendations/presentation/recently_viewd/recently_viewd.dart';
import 'package:widam/src/features/sales_orders/domain/sales_order/sales_order.dart';
import 'package:widam/src/features/time_slots/data/time_slots_repository.dart';
import 'package:widam/src/global_providers/global_providers.dart';

import 'feast_fixtures.dart';

class _FakeCartController extends CartController {
  _FakeCartController(this.cart);
  final Cart? cart;
  @override
  Future<Cart?> build() async => cart;
}

class _FakeUserData extends UserData {
  @override
  ({String token, String id, String fullName, String customerId})? build() =>
      (token: '', id: '', fullName: '', customerId: '');
}

Future<void> _pump(WidgetTester tester, Widget child, {Cart? cart}) async {
  tester.view.physicalSize = const Size(360, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ProviderScope(
    retry: (_, __) => null,
    overrides: [
      cartControllerProvider.overrideWith(() => _FakeCartController(cart)),
      userDataProvider.overrideWith(_FakeUserData.new),
      canVibrateProvider.overrideWith((ref) async => false),
      feastItemDetailsProvider.overrideWith((ref, id) async => feastItem()),
      geofenceDetailsProvider
          .overrideWith((ref) async => throw Exception('no slots')),
    ],
    child: MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: Scaffold(body: child),
    ),
  ));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
}

FeastPrimaryButton _button(WidgetTester tester) =>
    tester.widget(find.byType(FeastPrimaryButton));

void main() {
  testWidgets('the sheet lists the kitchens with their lowest price',
      (tester) async {
    await _pump(tester, const FeastKitchenSheet(itemId: 'WI-01655'));

    expect(find.text('DEMO - Al Wakrah Feast Kitchen'), findsOneWidget);
    expect(find.text('1,950 ر.ق'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the page asks for every option before adding', (tester) async {
    await _pump(tester,
        const FeastItemScreen(itemId: 'WI-01655', kitchenId: 's0c3mi8eut'));

    expect(find.text('اختر الخيارات المطلوبة (0 من 3)'), findsOneWidget);
    expect(_button(tester).onPressed, isNull);

    await tester.tap(find.text('4 قطع'));
    await tester.tap(find.text('مندي'));
    await tester.tap(find.text('+400 ر.ق'));
    await tester.pump();

    expect(find.text('أضف إلى السلة'), findsOneWidget);
    expect(_button(tester).onPressed, isNotNull);
    expect(find.text('2,050.00 ر.ق'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump();
    expect(find.text('4,100.00 ر.ق'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('"no cutting" chooses one tray and locks the others',
      (tester) async {
    await _pump(tester,
        const FeastItemScreen(itemId: 'WI-01655', kitchenId: 's0c3mi8eut'));

    await tester.tap(find.text('بدون تقطيع'));
    await tester.pump();
    expect(find.text('اختر الخيارات المطلوبة (2 من 3)'), findsOneWidget);
    expect(find.text('1,950.00 ر.ق'), findsOneWidget);

    await tester.tap(find.text('+400 ر.ق'), warnIfMissed: false);
    await tester.pump();
    expect(find.text('1,950.00 ر.ق'), findsOneWidget);
  });

  testWidgets('the cart shows the feast alone, with its choices',
      (tester) async {
    await _pump(tester, const AuthenticatedCart(), cart: feastCart());

    expect(find.byType(FeastCartItem), findsOneWidget);
    expect(find.text('وليمة خروف سوري'), findsOneWidget);
    expect(find.text('المطبخ: DEMO - Al Wakrah Feast Kitchen'), findsOneWidget);
    expect(find.text('Number of Trays: 2'), findsOneWidget);
    expect(find.text('تعديل الخيارات'), findsOneWidget);
    expect(find.text('3,300.00 ر.ق'), findsOneWidget);
    expect(find.text('800.00 ر.ق'), findsOneWidget);
    expect(find.byType(RecentlyViewd), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the cart warns when the options are gone', (tester) async {
    await _pump(tester, const AuthenticatedCart(),
        cart: feastCart(isAvailable: 0));

    expect(find.textContaining('لم تعد متاحة'), findsOneWidget);
  });

  // The online-only rule is suspended for now: see CheckoutBody.
  testWidgets('checkout takes cash on delivery for now', (tester) async {
    await _pump(tester, const CheckoutBody(),
        cart: feastCart(paymentMethod: paymentMethodJson(processor: 'Offline')));

    expect(find.textContaining('تُدفع إلكترونياً فقط'), findsNothing);
    expect(
        tester
            .widget<ForwardSubmitButton>(find.byType(ForwardSubmitButton))
            .onPressed,
        isNotNull);
  });

  testWidgets('checkout shows the choices and takes an online method',
      (tester) async {
    await _pump(tester, const CheckoutBody(),
        cart: feastCart(paymentMethod: paymentMethodJson(processor: 'QPay')));

    expect(find.text('المطبخ: DEMO - Al Wakrah Feast Kitchen'), findsOneWidget);
    expect(
        tester
            .widget<ForwardSubmitButton>(find.byType(ForwardSubmitButton))
            .onPressed,
        isNotNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a feast cart takes no other product', (tester) async {
    bool? isAccepted;
    Widget button({required bool isFeast}) => Consumer(
          builder: (context, ref, _) => TextButton(
            onPressed: () async => isAccepted =
                await confirmCartAccepts(context, ref, isFeast: isFeast),
            child: const Text('add'),
          ),
        );
    await _pump(
        tester,
        Column(children: [
          const Expanded(child: AuthenticatedCart()),
          button(isFeast: false)
        ]),
        cart: feastCart());
    await tester.tap(find.text('add'));
    await tester.pumpAndSettle();
    expect(find.text('سلتك فيها وليمة'), findsOneWidget);
    expect(isAccepted, isNull);
  });

  testWidgets('an order page shows what the feast cost', (tester) async {
    final order = SalesOrder.fromJson(const {
      'sales_order_id': 'SO-26-18204',
      'sales_order_date': '2026-12-22',
      'delivery_date': {'date': '2026-12-22', 'date_formatted': 'اليوم'},
      'time': '16:30',
      'status': 'Delivered',
      'grand_total': 4110.0,
      'currency': 'QAR',
      'total': 4100.0,
      'feast_charges': 800.0,
      'is_feast': 1,
      'delivery_charges': [
        {'delivery_method_id': 'DM-00008', 'delivery_charges': 10.0}
      ],
      'items': [
        {
          'website_item_id': 'WI-01655',
          'website_item_name': 'خروف سوري',
          'quantity': 2.0,
          'rate': 1650.0,
          'feast': feastLine,
          'feast_charge': 400.0,
        }
      ],
      'address': feastAddressJson,
    });
    await _pump(tester, FeastOrderDetailsBody(order: order, canReorder: true));

    expect(find.text('4,100.00 ر.ق'), findsOneWidget);
    expect(find.text('3,300.00 ر.ق'), findsOneWidget);
    expect(find.text('4,110.00 ر.ق'), findsOneWidget);
    expect(find.byType(FeastPrimaryButton), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
