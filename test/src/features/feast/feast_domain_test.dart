import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/src/features/cart/application/cart_service.dart';
import 'package:widam/src/features/cart/data/cart_repository.dart';
import 'package:widam/src/features/cart/presentation/utils/cart_amounts.dart';
import 'package:widam/src/features/checkout/data/checkout_repository.dart';
import 'package:widam/src/features/checkout/domain/order_delivery_summary.dart';
import 'package:widam/src/features/checkout/presentation/checkout_body/delivery_type_x.dart';
import 'package:widam/src/features/feast/domain/feast_kitchen_x.dart';
import 'package:widam/src/features/feast/domain/feast_options.dart';
import 'package:widam/src/features/feast/domain/feast_order_errors.dart';
import 'package:widam/src/features/feast/domain/feast_selection.dart';
import 'package:widam/src/features/sales_orders/domain/sales_order/item.dart';
import 'package:widam/src/network/exception/dio_exceptions.dart';
import 'package:widam/src/network/services/network_service.dart';
import 'package:widam/src/utils/utils.dart';

import 'feast_fixtures.dart';

const _cutting = 's1t8smhjmf';
const _cooking = 's1q0ful3p8';
const _trays = 's1mfsmfnir';

class _FakeNetwork implements NetworkService<Response> {
  _FakeNetwork(this.data);

  final Object data;
  Object? sentData;
  Map<String, dynamic>? sentQuery;

  Response _answer(String url, Object? body, Map<String, dynamic>? query) {
    sentData = body;
    sentQuery = query;
    return Response(
        requestOptions: RequestOptions(path: url),
        data: {'status_code': 200, 'message': '', 'error': 0, 'data': data});
  }

  @override
  Future<Response> put(String url,
          {data,
          Map<String, dynamic>? queryParameters,
          Map<String, String>? headers}) async =>
      _answer(url, data, queryParameters);

  @override
  Future<Response> post(String url,
          {data,
          Map<String, dynamic>? queryParameters,
          Map<String, String>? headers}) async =>
      _answer(url, data, queryParameters);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ApiException _error(int status, Map<String, dynamic> data) {
  final request = RequestOptions(path: '');
  return ApiException(
      request,
      'message',
      Response(
          requestOptions: request, statusCode: status, data: {'data': data}));
}

void main() {
  final kitchen = FeastKitchen.fromJson(feastKitchen);

  group('kitchen options', () {
    test('need one value each, and their prices add up', () {
      expect(kitchen.isComplete({_cutting: '4 Pieces'}), isFalse);
      final selected = {_cutting: '4 Pieces', _cooking: 'Mandi', _trays: '2'};
      expect(kitchen.isComplete(selected), isTrue);
      expect(kitchen.chargeOf(selected), 400);
      expect(kitchen.lowestCharge, 300);
      expect(kitchen.dishes, ['مندي']);
    });

    test('a whole lamb is locked to one tray', () {
      final trays = kitchen.options.last;
      final selected =
          kitchen.normalize({_cutting: 'No Cutting', _trays: '2'});
      expect(selected[_trays], '1');
      expect(kitchen.isLockedToOneTray(trays, selected), isTrue);
      expect(
          kitchen.isLockedToOneTray(trays, {_cutting: '4 Pieces'}), isFalse);
    });

    test('drop values that are no longer offered', () {
      expect(kitchen.normalize({_cooking: 'Kabsa', _cutting: '4 Pieces'}),
          {_cutting: '4 Pieces'});
    });
  });

  group('the cart API', () {
    test('takes the kitchen and every option of a new feast', () async {
      final network = _FakeNetwork(feastCartJson());
      final cart = await CartRepository(network).updateFeastLine(
        itemId: 'WI-01655',
        quantity: 2,
        selection: const FeastSelection(
            kitchenId: 's0c3mi8eut',
            values: {_cutting: '4 Pieces', _cooking: 'Mandi', _trays: '2'}),
        warehouseId: 'W',
      );
      final form = Map.fromEntries((network.sentData as FormData).fields);
      expect(jsonDecode(form['website_items']!), [
        {
          'website_item_id': 'WI-01655',
          'quantity': 2,
          'feast': {
            'kitchen_id': 's0c3mi8eut',
            'options': [
              {'option_id': _cutting, 'value': '4 Pieces'},
              {'option_id': _cooking, 'value': 'Mandi'},
              {'option_id': _trays, 'value': '2'},
            ],
          },
        }
      ]);
      expect(network.sentQuery, {'warehouse': 'W'});
      expect(cart?.feast, 1);
      expect(getAllCartItems(cart?.cartContent).single.feast?.kitchenId,
          's0c3mi8eut');
    });

    test('removes a line by its row', () async {
      final network = _FakeNetwork(feastCartJson());
      await CartRepository(network).updateFeastLine(
          itemId: 'WI-01655', quantity: 0, row: '6hl179e8be');
      final form = Map.fromEntries((network.sentData as FormData).fields);
      expect(jsonDecode(form['website_items']!), [
        {'website_item_id': 'WI-01655', 'quantity': 0, 'row': '6hl179e8be'}
      ]);
    });

    test('place_order confirms a new price only when asked to', () async {
      final network = _FakeNetwork({
        'redirect_url': 'https://example.test',
        'success_message': '',
        'fail_message': '',
      });
      final repository = CheckoutRepository(network);
      await repository.palceOrder('CART-1', 'ar', 0, 'W');
      expect(network.sentData, isNot(contains('confirm_price_change')));
      await repository.palceOrder('CART-1', 'ar', 0, 'W', true);
      expect(network.sentData, containsPair('confirm_price_change', 1));
    });
  });

  group('a feast cart', () {
    test('counts the options once, and ignores the price modifier', () {
      final cart = feastCart();
      final line = getAllCartItems(cart.cartContent).single;
      expect(line.lineTotal(2), 4100);
      expect(cart.slaughterFees, 0);
      expect(cart.productsTotal, 3300);
    });

    test('needs a slot', () {
      expect(isDeliverySlotMissing(feastCart(hasSlot: false)), isTrue);
      expect(isDeliverySlotMissing(feastCart()), isFalse);
    });

    test('is blocked when its options are gone', () {
      expect(hasUnavailableItems(feastCart().cartContent), isFalse);
      expect(
          hasUnavailableItems(feastCart(isAvailable: 0).cartContent), isTrue);
    });

    test('shows its slot after the order is placed', () {
      expect(OrderDeliverySummary.fromCart(feastCart())?.slots.single.title,
          'Feast Delivery');
    });
  });

  test('place_order errors are read', () {
    final change = FeastPriceChange.fromError(
        _error(409, {'price_changed': 1, 'grand_total': 4350.0}));
    expect(change?.grandTotal, 4350);
    expect(FeastPriceChange.fromError(_error(409, {'order_rejected': 1})),
        isNull);
    expect(
        invalidFeastLinesMessage(_error(422, {
          'invalid_feast_lines': [
            {'row': 'r', 'message': 'Mandi is no longer offered'}
          ]
        })),
        'Mandi is no longer offered');
    expect(invalidFeastLinesMessage(_error(422, {})), isNull);
  });

  test('an order line keeps what was chosen', () {
    final item = Item.fromJson(const {
      'website_item_id': 'WI-01655',
      'quantity': 2.0,
      'rate': 1650.0,
      'row': '6hl179e8be',
      'feast': feastLine,
      'feast_charge': 400.0,
    });
    expect(item.feast?.options, hasLength(3));
    expect(item.feastCharge, 400);
  });
}
