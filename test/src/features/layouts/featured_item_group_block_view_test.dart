import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/features/layouts/domain/basic_item_group/basic_item_group.dart';
import 'package:widam/src/features/layouts/domain/block.dart';
import 'package:widam/src/features/layouts/presentation/featured_item_group/featured_item_group_block_view.dart';
import 'package:widam/src/features/layouts/presentation/featured_item_group/widgets/featured_item_group_frame.dart';
import 'package:widam/src/features/layouts/presentation/featured_item_group/widgets/featured_item_group_card.dart';

const _background = '#449CF0';

Future<void> _pump(WidgetTester tester,
    {required int items, required int hasGradient}) async {
  tester.view.physicalSize = const Size(390, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final block = Block<List<BasicItemGroup>>.fromJson({
    'block_id': 'B',
    'block_type': 'Featured Item Group',
    'title': 'منتجات الدجاج',
    'background': _background,
    'has_gradient': hasGradient,
    'is_dynamic': 0,
    'data': [
      for (var i = 1; i <= items; i++)
        {
          'item_group_id': 'IG$i',
          'item_group_name': 'دجاج $i',
          'item_group_image': '',
          'parameters': null,
        }
    ],
  }, (data) => [for (final json in data) BasicItemGroup.fromJson(json)]);

  await tester.pumpWidget(ProviderScope(
    child: MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(
        body: SingleChildScrollView(
          child: FeaturedItemGroupBlockView(block: block),
        ),
      ),
    ),
  ));
  await tester.pump();
}

/// Different top positions of the cards of the first section.
int _rows(WidgetTester tester) {
  final cards = find.descendant(
      of: find.byType(FeaturedItemGroupFrame).first,
      matching: find.byType(FeaturedItemGroupCard));
  return {
    for (final element in cards.evaluate())
      tester.getTopLeft(find.byWidget(element.widget)).dy,
  }.length;
}

List<Color> _colors(WidgetTester tester, int section) {
  final container = tester.widget<Container>(find
      .descendant(
          of: find.byType(FeaturedItemGroupFrame).at(section),
          matching: find.byType(Container))
      .first);
  return (container.decoration! as BoxDecoration).gradient!.colors;
}

void main() {
  testWidgets('without a gradient: one section in the flat API color',
      (tester) async {
    await _pump(tester, items: 2, hasGradient: 0);
    expect(find.byType(FeaturedItemGroupFrame), findsOneWidget);
    expect(_colors(tester, 0).toSet(), {const Color(0xFF449CF0)});
  });

  testWidgets('with a gradient: both versions use the API color',
      (tester) async {
    await _pump(tester, items: 2, hasGradient: 1);
    expect(find.byType(FeaturedItemGroupFrame), findsNWidgets(2));
    expect(_colors(tester, 0)[1], const Color(0xFF449CF0));
    expect(_colors(tester, 1),
        const [Color(0xFF449CF0), Color(0xFFE1F1D3)]);
  });

  for (final (items, rows) in [(1, 1), (2, 1), (3, 2), (4, 2), (7, 2)]) {
    testWidgets('$items items show in $rows row(s)', (tester) async {
      await _pump(tester, items: items, hasGradient: 0);
      expect(find.byType(FeaturedItemGroupCard), findsNWidgets(items));
      expect(_rows(tester), rows);
    });
  }

  testWidgets('more than four items scroll sideways', (tester) async {
    await _pump(tester, items: 7, hasGradient: 0);
    final first = find.byType(FeaturedItemGroupCard).first;
    final before = tester.getTopLeft(first).dx;
    // Arabic: the next products are on the left.
    await tester.drag(first, const Offset(250, 0));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(first).dx, greaterThan(before));
  });
}
