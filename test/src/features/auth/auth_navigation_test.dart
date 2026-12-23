import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/common_widgets/app_close_button.dart';
import 'package:widam/src/constants/keys.dart';
import 'package:widam/src/features/app_data/data/app_data_repository.dart';
import 'package:widam/src/features/app_data/domain/app_data/app_data.dart';
import 'package:widam/src/features/app_data/presentation/splash_screen/splash_error.dart';
import 'package:widam/src/features/auth/presentation/login_screen/login_screen.dart'
    as login;
import 'package:widam/src/global_providers/global_providers.dart';
import 'package:widam/src/network/exception/dio_exceptions.dart';
import 'package:widam/src/routing/app_router.dart';
import 'package:widam/src/routing/app_router.gr.dart';

class _FailingAppDataRepository implements AppDataRepository {
  int requests = 0;

  @override
  Future<AppData> getAppData(String geofenceId) async {
    requests++;
    throw AppException('session expired');
  }
}

void main() {
  late AppRouter router;
  late _FailingAppDataRepository repository;

  // The wide test font would overflow the mobile number prefix.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await (FontLoader('Montserrat')
          ..addFont(
              rootBundle.load('assets/fonts/montserrat/Montserrat-Regular.ttf')))
        .load();
  });

  /// Opens the app, whose first request fails, then the sign-in page.
  Future<void> pumpLogin(WidgetTester tester, {required bool hasPageBehind}) async {
    SharedPreferences.setMockInitialValues({Keys.geofenceId: 'GEO001'});
    repository = _FailingAppDataRepository();
    router = AppRouter();
    final container = ProviderContainer(
      overrides: [appDataRepositoryProvider.overrideWithValue(repository)],
      retry: (retryCount, error) => null,
    );
    addTearDown(container.dispose);
    await container.read(sharedPreferencesProvider.future);
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router.config(),
        theme: ThemeData(fontFamily: 'Montserrat'),
        locale: const Locale('en'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    ));
    await _settle(tester);
    if (hasPageBehind) {
      router.push(const LoginScreen());
    } else {
      router.replaceAll([const LoginScreen()]);
    }
    await _settle(tester);
    expect(find.byType(login.LoginScreen), findsOneWidget);
    expect(repository.requests, 1);
  }

  testWidgets('closing the sign-in page after an expired session restarts the app',
      (tester) async {
    await pumpLogin(tester, hasPageBehind: false);

    await tester.tap(find.byType(AppCloseButton));
    await _settle(tester);

    expect(find.byType(login.LoginScreen), findsNothing);
    expect(find.byType(SplashError), findsOneWidget);
    expect(repository.requests, 2);
  });

  testWidgets('the system back button does the same', (tester) async {
    await pumpLogin(tester, hasPageBehind: false);

    await tester.binding.handlePopRoute();
    await _settle(tester);

    expect(find.byType(login.LoginScreen), findsNothing);
    expect(repository.requests, 2);
  });

  testWidgets('closing the sign-in page returns to the page behind it',
      (tester) async {
    await pumpLogin(tester, hasPageBehind: true);

    await tester.tap(find.byType(AppCloseButton));
    await _settle(tester);

    expect(find.byType(login.LoginScreen), findsNothing);
    expect(repository.requests, 1);
  });
}

/// The splash GIF never settles.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}
