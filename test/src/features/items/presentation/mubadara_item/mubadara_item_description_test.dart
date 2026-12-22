import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/features/items/domain/item_specification/item_specification.dart';
import 'package:widam/src/features/items/presentation/mubadara_item/widgets/mubadara_item_description.dart';
import 'package:widam/src/features/items/presentation/mubadara_item/widgets/mubadara_item_facts.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('ar'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ));
    await tester.pumpAndSettle();
  }

  testWidgets('a long description expands and collapses', (tester) async {
    await pump(tester, MubadaraItemDescription(text: 'خروف عربي محلي ' * 40));
    final collapsed = tester.getSize(find.byType(MubadaraItemDescription));

    await tester.tap(find.text('اقرأ المزيد'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(MubadaraItemDescription)).height,
        greaterThan(collapsed.height));

    await tester.tap(find.text('عرض أقل'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(MubadaraItemDescription)), collapsed);
  });

  testWidgets('a short description has no button', (tester) async {
    await pump(tester, const MubadaraItemDescription(text: 'خروف'));
    expect(find.byType(TextButton), findsNothing);
  });

  testWidgets('shows every specification', (tester) async {
    await pump(
      tester,
      const MubadaraItemFacts(specifications: [
        ItemSpecification(label: 'الوزن', description: '14 - 17 كغ'),
        ItemSpecification(label: 'المنشأ', description: 'محلي'),
      ]),
    );
    expect(find.text('14 - 17 كغ'), findsOneWidget);
    expect(find.text('محلي'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
