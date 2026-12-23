import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:widam/generated/l10n.dart';
import 'package:widam/src/features/addresses/application/local_location_info.dart';
import 'package:widam/src/features/app_data/data/app_data_repository.dart';
import 'package:widam/src/features/app_data/domain/app_data/app_data.dart';
import 'package:widam/src/features/app_data/presentation/app_initial_screen/app_initial_controller.dart';
import 'package:widam/src/features/app_data/presentation/splash_screen/splash_error.dart';
import 'package:widam/src/global_providers/global_providers.dart';
import 'package:widam/src/network/exception/dio_exceptions.dart';

/// Records the geofence of each request and always fails, like a server
/// that can't be reached.
class _FailingAppDataRepository implements AppDataRepository {
  final geofenceIds = <String>[];

  @override
  Future<AppData> getAppData(String geofenceId) async {
    geofenceIds.add(geofenceId);
    throw AppException('no connection');
  }
}

void main() {
  late _FailingAppDataRepository repository;
  late ProviderContainer container;
  late WidgetRef widgetRef;

  /// Starts the app without a saved location, up to the location sheet.
  Future<AppInitialController> startApp(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await S.load(const Locale('en'));
    repository = _FailingAppDataRepository();
    container = ProviderContainer(
      overrides: [appDataRepositoryProvider.overrideWithValue(repository)],
      retry: (retryCount, error) => null,
    );
    addTearDown(container.dispose);
    await container.read(sharedPreferencesProvider.future);
    container.listen(appInitialControllerProvider, (previous, next) {});
    await tester.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: Consumer(builder: (context, ref, child) {
        widgetRef = ref;
        return const SizedBox();
      }),
    ));
    expect(await container.read(appInitialControllerProvider.future),
        isA<GoLocationSelector>());
    return container.read(appInitialControllerProvider.notifier);
  }

  testWidgets('first start asks for the app data with the chosen geofence',
      (tester) async {
    final controller = await startApp(tester);

    await controller.setDefaultAddress(
        widgetRef, 'GEO001', '25.2', '51.5', 'Warehouse');
    await tester.pumpAndSettle();

    expect(repository.geofenceIds, ['GEO001']);
    expect(container.read(localLocationInfoProvider).warehouseId, 'Warehouse');
  });

  testWidgets('retry asks the server again after a failed start',
      (tester) async {
    final controller = await startApp(tester);
    await controller.setDefaultAddress(widgetRef, 'GEO001', '25.2', '51.5');
    await tester.pumpAndSettle();
    expect(container.read(appInitialControllerProvider).hasError, isTrue);

    controller.retry();
    await tester.pumpAndSettle();

    expect(repository.geofenceIds, ['GEO001', 'GEO001']);
  });

  testWidgets('a location without a geofence shows an error, then asks again',
      (tester) async {
    final controller = await startApp(tester);
    await controller.setDefaultAddress(widgetRef, null, '25.2', '51.5');
    expect(container.read(appInitialControllerProvider).hasError, isTrue);

    controller.retry();

    expect(await container.read(appInitialControllerProvider.future),
        isA<GoLocationSelector>());
    expect(repository.geofenceIds, isEmpty);
  });

  testWidgets('the splash error shows the message and retries',
      (tester) async {
    var retries = 0;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: const [S.delegate],
      home: SplashError(
          error: AppException('no connection'), onRetry: () => retries++),
    ));
    await tester.pumpAndSettle();

    expect(find.text('no connection'), findsOneWidget);
    await tester.tap(find.byType(ElevatedButton));
    expect(retries, 1);
  });
}
