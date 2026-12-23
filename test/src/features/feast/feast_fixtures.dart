import 'package:widam/src/features/cart/domain/cart/cart.dart';
import 'package:widam/src/features/items/domain/item_details/item_details.dart';

/// The samples of the feast API doc.
const feastKitchen = {
  'kitchen_id': 's0c3mi8eut',
  'kitchen_title': 'DEMO - Al Wakrah Feast Kitchen',
  'options': [
    {
      'option_id': 's1t8smhjmf',
      'option_title': 'Cutting Type',
      'values': [
        {
          'value': 'No Cutting',
          'value_title': 'بدون تقطيع',
          'value_image': null,
          'price': 0.0
        },
        {
          'value': '4 Pieces',
          'value_title': '4 قطع',
          'value_image': null,
          'price': 0.0
        },
      ],
    },
    {
      'option_id': 's1q0ful3p8',
      'option_title': 'Cooking Type',
      'values': [
        {
          'value': 'Mandi',
          'value_title': 'مندي',
          'value_image': null,
          'price': 0.0
        },
      ],
    },
    {
      'option_id': 's1mfsmfnir',
      'option_title': 'Number of Trays',
      'values': [
        {'value': '1', 'value_title': '1', 'value_image': null, 'price': 300.0},
        {'value': '2', 'value_title': '2', 'value_image': null, 'price': 400.0},
      ],
    },
  ],
};

const feastLine = {
  'kitchen_id': 's0c3mi8eut',
  'kitchen_title': 'DEMO - Al Wakrah Feast Kitchen',
  'options': [
    {
      'option_id': 's1t8smhjmf',
      'option_title': 'Cutting Type',
      'value': '4 Pieces',
      'value_title': '4 Pieces'
    },
    {
      'option_id': 's1q0ful3p8',
      'option_title': 'Cooking Type',
      'value': 'Mandi',
      'value_title': 'Mandi'
    },
    {
      'option_id': 's1mfsmfnir',
      'option_title': 'Number of Trays',
      'value': '2',
      'value_title': '2'
    },
  ],
};

Map<String, dynamic> feastItemJson([Map<String, dynamic> extra = const {}]) => {
      'website_item_id': 'WI-01655',
      'stock_uom': 'Nos',
      'website_item_type': 'S',
      'status': 'Enabled',
      'requires_preparation': 0,
      'min_qty': 1.0,
      'max_qty': 10.0,
      'popularity': 0,
      'website_item_name': 'خروف سوري',
      'description': '',
      'short_description': '',
      'web_long_description': '',
      'is_express_item': 0,
      // The server sends a modifier on feast items: it must not count.
      'is_price_modifier': 1,
      'price_modifier': 50.0,
      'price': {
        'website_item_price': 1650.0,
        'discount_percent': 0.0,
        'discount_amount': 0.0,
        'discounted_price': 1650.0,
        'currency': 'QAR',
      },
      'in_stock': 1,
      'tags': <dynamic>[],
      'additional_images': <dynamic>[],
      'website_specifications': <dynamic>[],
      'is_feast_item': 1,
      ...extra,
    };

ItemDetails feastItem() => ItemDetails.fromJson(feastItemJson({
      'feast_options': {
        'kitchens': [feastKitchen]
      }
    }));

Map<String, dynamic> feastCartLineJson({int isAvailable = 1}) => feastItemJson({
      'qty_in_cart': 2.0,
      'row': '6hl179e8be',
      'feast': {...feastLine, 'is_available': isAvailable},
      'feast_charge': 400.0,
    });

Map<String, dynamic> feastCartJson(
        {bool hasSlot = true,
        int isAvailable = 1,
        Map<String, dynamic>? paymentMethod}) =>
    {
      'quotation_id': 'CART-26-25520',
      'date': '2026-12-22',
      'currency': 'QAR',
      'total': 4100.0,
      'total_qty': 2.0,
      'total_charges': 10.0,
      'total_feast_charges': 800.0,
      'total_discount_amount': 0.0,
      'grand_total': 4110.0,
      'feast': 1,
      'split': 0,
      'pickup': 0,
      'express': 0,
      'mubadara': 0,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      'shipping_address_details': feastAddressJson,
      'delivery_charges': <dynamic>[],
      'order_total': {'minimum_order_amount': 1.0, 'remainder_amount': 0.0},
      'cart_content': {
        'feast_delivery': {
          'delivery_method_id': 'DM-00008',
          'delivery_method_title': 'Feast Delivery',
          'delivery_date': hasSlot
              ? {'date': '2026-12-24', 'date_formatted': 'غدا, 24 ديسمبر'}
              : null,
          'time_slot': hasSlot
              ? {'time_slot_id': 'TS-00074', 'time_formatted': '04:30 - 05:00'}
              : null,
          'website_items': [feastCartLineJson(isAvailable: isAvailable)],
          'delivery_charges': 10.0,
          'sub_total': 4100.0,
        },
      },
    };

Cart feastCart(
        {bool hasSlot = true,
        int isAvailable = 1,
        Map<String, dynamic>? paymentMethod}) =>
    Cart.fromJson(feastCartJson(
        hasSlot: hasSlot,
        isAvailable: isAvailable,
        paymentMethod: paymentMethod));

Map<String, dynamic> paymentMethodJson({required String processor}) => {
      'payment_method_id': 'PM',
      'enabled': 1,
      'icon': '',
      'priority': 1,
      'title': 'PM',
      'payment_type': 'Card',
      'processor': processor,
    };

const feastAddressJson = {
  'address_id': 'A',
  'address_title': 'Home',
  'address_type': 'Shipping',
  'street_no': '904',
  'building_no': '74',
  'zone': '1',
  'country': {'country_id': 'QA', 'country_name': 'Qatar'},
  'latitude': '25',
  'longitude': '51',
  'phone': '',
  'full_name': '',
};
