import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/features/cart/domain/cart/fulfilment/fulfilment_collector.dart';
import 'package:widam/src/features/mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_collector.dart';
import 'package:widam/src/features/mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_slot_picker.dart';

Future<void> _pump(WidgetTester tester) async {
  tester.view.physicalSize = const Size(393, 420);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ProviderScope(
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Montserrat'),
      locale: const Locale('en'),
      supportedLocales: S.delegate.supportedLocales,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            MubadaraCheckoutSlotPicker(
              dates: const [
                MubadaraCheckoutDateOption(
                    date: '2026-12-23',
                    dateFormatted: 'Today, 23 December',
                    isEnabled: true),
                MubadaraCheckoutDateOption(
                    date: '2026-12-24',
                    dateFormatted: 'Tomorrow, 24 December',
                    isEnabled: true),
              ],
              shownDate: '2026-12-24',
              slots: const [
                MubadaraCheckoutSlotOption(
                    timeSlotId: 'S',
                    timeFormatted: '09:00 AM - 06:00 PM',
                    isFull: false),
              ],
              selectedDate: '2026-12-24',
              selectedTimeSlotId: 'S',
              onDateTap: (_) {},
              onSlotTap: (_) {},
            ),
            const SizedBox(height: 24),
            const MubadaraCheckoutCollector(
              collector:
                  FulfilmentCollector(type: 'Myself', name: null, qid: null),
            ),
          ]),
        ),
      ),
    ),
  ));
  await tester.pump();
}

void main() {
  testWidgets('"Me" fills the height of its frame', (tester) async {
    await _pump(tester);
    final segment =
        find.ancestor(of: find.text('Me'), matching: find.byType(Material));
    // The frame is 54 high with a padding of 4.
    expect(tester.getSize(segment.first).height, 46);
  });

  testWidgets('date cards shorten the English month', (tester) async {
    await _pump(tester);
    expect(find.text('24 Dec'), findsOneWidget);
    expect(find.text('24 December'), findsNothing);
  });
}
