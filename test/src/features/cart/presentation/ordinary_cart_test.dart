import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/common_widgets/forward_submit_button.dart';
import 'package:widam/src/features/auth/application/user_data_provider.dart';
import 'package:widam/src/features/cart/application/cart_service.dart';
import 'package:widam/src/features/cart/domain/cart/cart.dart';
import 'package:widam/src/features/cart/presentation/cart_body/cart_body.dart';
import 'package:widam/src/features/cart/presentation/cart_body/cart_controller.dart';
import 'package:widam/src/features/cart/presentation/cart_body/cart_item/cart_item.dart';
import 'package:widam/src/features/cart/presentation/cart_body/widgets/mubadara_tag.dart';
import 'package:widam/src/features/checkout/presentation/checkout_body/checkout_body.dart';
import 'package:widam/src/features/time_slots/data/time_slots_repository.dart';
import 'package:widam/src/features/time_slots/domain/geofence_details/geofence_details.dart';
import 'package:widam/src/global_providers/global_providers.dart';

const _slot = {'time_slot_id': 'TS1', 'time_formatted': '08:00 - 12:00'};
const _date = {'date': '2026-12-23', 'date_formatted': 'غدا, 23 ديسمبر'};

Map<String, dynamic> _item(String id, {num quantity = 2, double fee = 0}) => {
      'website_item_id': id,
      'stock_uom': 'Nos',
      'website_item_type': 'S',
      'status': 'Enabled',
      'requires_preparation': 0,
      'min_qty': 1.0,
      'max_qty': 10.0,
      'qty_in_cart': quantity,
      'popularity': 0,
      'website_item_name': 'منتج $id',
      'description': '',
      'short_description': '',
      'web_long_description': '',
      'is_express_item': 0,
      'is_price_modifier': fee > 0 ? 1 : 0,
      'price_modifier': fee,
      'price': {
        'website_item_price': 100.0,
        'discount_percent': 0.0,
        'discount_amount': 0.0,
        'discounted_price': 100.0,
        'currency': 'QAR',
      },
      'in_stock': 1,
      'tags': <dynamic>[],
      'additional_images': <dynamic>[],
      'website_specifications': <dynamic>[],
      'warehouse': {'warehouse_id': 'W', 'warehouse_name': 'المستودع'},
    };

Map<String, dynamic> _group(String title, List<Map<String, dynamic>> items,
        {bool hasSlot = true}) =>
    {
      'delivery_method_id': title,
      'delivery_method_title': title,
      'delivery_date': hasSlot ? _date : null,
      'time_slot': hasSlot ? _slot : null,
      'website_items': items,
      'delivery_charges': 10.0,
      'sub_total': 200.0,
    };

Cart _cart(Map<String, dynamic> content, {double total = 200}) =>
    Cart.fromJson({
      'quotation_id': 'CART-1',
      'date': '2026-12-22',
      'currency': 'QAR',
      'total': total,
      'total_qty': 2.0,
      'total_charges': 10.0,
      'total_discount_amount': 0.0,
      'grand_total': total + 10,
      'split': 0,
      'pickup': 0,
      'express': 0,
      'mubadara': 0,
      'delivery_charges': <dynamic>[],
      'order_total': {'minimum_order_amount': 1.0, 'remainder_amount': 0.0},
      'cart_content': content,
    });

final _geofence = GeofenceDetails.fromJson({
  'geofence_id': 'G',
  'geofence_name': 'G',
  'delivery_methods': [
    {
      'delivery_method_id': 'Normal',
      'type': 'Normal',
      'minimum_order_amount': 0,
      'delivery_method_title': 'Normal',
      'delivery_charges': 10.0,
      'time_slot_group': {
        'time_slot_group_id': 'TG',
        'time_slot_group_name': 'TG',
        'dates': [
          {
            ..._date,
            'time_slots': [
              _slot,
              {'time_slot_id': 'TS2', 'time_formatted': '12:00 - 16:00'},
            ],
          },
        ],
      },
    },
  ],
});

class _FakeCartController extends CartController {
  _FakeCartController(this.cart);
  final Cart cart;
  @override
  Future<Cart?> build() async => cart;
}

class _FakeUserData extends UserData {
  @override
  ({String token, String id, String fullName, String customerId})? build() =>
      (token: '', id: '', fullName: '', customerId: '');
}

class _FakeUpdateCart extends UpdateCart {
  static final calls = <({String? timeSlot, String? deliveryDate})>[];

  @override
  Future<bool> updateCart(
      {String? itemId,
      int? quantity,
      String? shippingAddressId,
      String? timeSlot,
      String? qid,
      file,
      String? couponCode,
      String? paymentMethodId,
      String? paymentTokenId,
      int? paymentToken,
      String? deliveryDate,
      int? useWalletBalance,
      String? attributionToken,
      bool? isPriceModifier,
      String? pickupPointId,
      String? itemWarehouseId,
      bool? express,
      bool? expressPickup,
      List<Map<String, String>>? productOptions}) async {
    calls.add((timeSlot: timeSlot, deliveryDate: deliveryDate));
    return true;
  }
}

Future<void> _pump(WidgetTester tester, Widget child, Cart cart) async {
  tester.view.physicalSize = const Size(360, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  _FakeUpdateCart.calls.clear();
  await tester.pumpWidget(ProviderScope(
    retry: (_, __) => null,
    overrides: [
      cartControllerProvider.overrideWith(() => _FakeCartController(cart)),
      userDataProvider.overrideWith(_FakeUserData.new),
      updateCartProvider.overrideWith(_FakeUpdateCart.new),
      canVibrateProvider.overrideWith((ref) async => false),
      geofenceDetailsProvider.overrideWith((ref) async => _geofence),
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

void main() {
  testWidgets('an ordinary cart line has quantity buttons and no tag',
      (tester) async {
    await _pump(tester, const AuthenticatedCart(),
        _cart({'normal_delivery': _group('Normal', [_item('A')])}));

    expect(find.byType(CartItem), findsOneWidget);
    expect(find.byType(MubadaraTag), findsNothing);
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('3'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove));
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('the fee is taken out of the products, not added to the total',
      (tester) async {
    await _pump(
        tester,
        const AuthenticatedCart(),
        _cart({
          'normal_delivery': _group('Normal', [_item('A', fee: 25)])
        }));

    expect(find.text('رسوم الذبح والتقطيع'), findsOneWidget);
    expect(find.text('50.00 ر.ق'), findsOneWidget);
    expect(find.text('150.00 ر.ق'), findsNWidgets(2));
    expect(find.text('200.00 ر.ق'), findsNWidgets(2));
  });

  testWidgets('a split cart shows both groups', (tester) async {
    await _pump(
        tester,
        const AuthenticatedCart(),
        _cart({
          'normal_delivery': _group('Normal', [_item('A')]),
          'express_delivery': _group('Express', [_item('B')]),
        }));

    expect(find.text('Normal'), findsOneWidget);
    expect(find.text('Express'), findsOneWidget);
    expect(find.byType(CartItem), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('checkout saves the tapped slot like the old sheet did',
      (tester) async {
    await _pump(
        tester,
        const CheckoutBody(),
        _cart({
          'normal_delivery': _group('Normal', [_item('A')], hasSlot: false)
        }));

    expect(find.text('اختر موعد التوصيل للمتابعة'), findsOneWidget);
    expect(find.text('تطبيق كوبون الخصم'), findsOneWidget);
    expect(find.text('طلب مبادرة'), findsNothing);
    expect(
        tester
            .widget<ForwardSubmitButton>(find.byType(ForwardSubmitButton))
            .onPressed,
        isNull);

    await tester.tap(find.text('12:00 - 16:00'));
    await tester.pump();
    expect(_FakeUpdateCart.calls,
        [(timeSlot: 'TS2', deliveryDate: '2026-12-23')]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an express checkout has no slot to choose', (tester) async {
    await _pump(tester, const CheckoutBody(),
        _cart({'express_delivery': _group('Express', [_item('B')])}));

    expect(find.text('موعد التوصيل'), findsNothing);
    expect(find.text('اختر طريقة الدفع للمتابعة'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
