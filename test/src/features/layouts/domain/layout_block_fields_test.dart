import 'package:flutter_test/flutter_test.dart';
import 'package:widam/src/features/layouts/domain/banner/banner.dart';
import 'package:widam/src/features/layouts/domain/basic_item_group/basic_item_group.dart';
import 'package:widam/src/features/layouts/domain/block_types.dart';
import 'package:widam/src/features/layouts/domain/layout.dart';

/// Block fields every block sends; tests add or override the rest.
Map<String, dynamic> _blockJson(Map<String, dynamic> fields) => {
      'block_id': 'BLOCK-TEST',
      'title': 'Title',
      'show_title': 1,
      'show_title_block': 1,
      'background': '#ffffff',
      'icon': null,
      'is_dynamic': 0,
      ...fields,
    };

const _itemGroupJson = {
  'item_group_id': 'IG001',
  'item_group_name': 'Beef',
  'item_group_image': 'https://example.com/beef.png',
  'parameters': null,
};

const _bannerJson = {
  'banner_type': 'Banner',
  'banner_link': null,
  'banner_image': 'https://example.com/banner.png',
  'mubadara_id': null,
  'udhiyah': 0,
};

void main() {
  group('has_gradient', () {
    test('1 turns the gradient on', () {
      final block = Layout.fromJsonToBlock(_blockJson({
        'block_type': 'Banner',
        'has_gradient': 1,
        'data': [_bannerJson],
      }));
      expect(block.hasGradient, isTrue);
    });

    test('0 or missing keeps the flat color', () {
      final withZero = Layout.fromJsonToBlock(_blockJson({
        'block_type': 'Banner',
        'has_gradient': 0,
        'data': [_bannerJson],
      }));
      final missing = Layout.fromJsonToBlock(
          _blockJson({'block_type': 'Banner', 'data': [_bannerJson]}));
      expect(withZero.hasGradient, isFalse);
      expect(missing.hasGradient, isFalse);
    });
  });

  group('banner_view', () {
    test('reads Vertical', () {
      final block = Layout.fromJsonToBlock(_blockJson({
        'block_type': 'Banner',
        'banner_view': 'Vertical',
        'data': [_bannerJson, _bannerJson],
      }));
      expect(block.bannerView, BannerViewType.vertical);
      expect(block.data, isA<List<Banner>>());
    });

    test('missing or unknown values fall back to Horizontal', () {
      final missing = Layout.fromJsonToBlock(
          _blockJson({'block_type': 'Banner', 'data': [_bannerJson]}));
      final unknown = Layout.fromJsonToBlock(_blockJson({
        'block_type': 'Banner',
        'banner_view': 'Diagonal',
        'data': [_bannerJson],
      }));
      expect(missing.bannerView, BannerViewType.horizontal);
      expect(unknown.bannerView, BannerViewType.horizontal);
    });
  });

  test('reads background_image of a Mubadara block', () {
    final block = Layout.fromJsonToBlock(_blockJson({
      'block_type': 'Mubadara',
      'background_image': 'https://example.com/mubadara-bg-ar.png',
      'data': <dynamic>[],
    }));
    expect(block.backgroundImage, 'https://example.com/mubadara-bg-ar.png');
  });

  test('parses Featured Item Group data as item groups', () {
    final block = Layout.fromJsonToBlock(_blockJson({
      'block_type': 'Featured Item Group',
      'view_type': 'Square',
      'item_group_background': '#FFFFFF',
      'data': [_itemGroupJson],
    }));
    expect(block.data, isA<List<BasicItemGroup>>());
    expect((block.data as List<BasicItemGroup>).single.itemGroupName, 'Beef');
    expect(BlockTypes.supported, contains(block.blockType));
  });

  test('keeps an unknown block type and marks it as unsupported', () {
    final block = Layout.fromJsonToBlock(_blockJson({
      'block_type': 'Something New',
      'data': [
        {'any': 'shape'}
      ],
    }));
    expect(block.blockType, 'Something New');
    expect(BlockTypes.supported, isNot(contains(block.blockType)));
  });
}
