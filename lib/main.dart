import 'dart:async';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widam/src/features/notifications/application/notifications_service.dart';
import 'package:widam/src/global_providers/global_providers.dart';
import 'package:widam/src/riverpod_observer.dart';

import 'firebase_options.dart';
import 'src/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Riverpod 3 retries failed providers automatically; keep the old
  // behaviour so API errors surface immediately instead of being retried.مح 
  final container = ProviderContainer(
    observers: [RiverpodObserver()],
    retry: (retryCount, error) => null,
  );
  await container.read(sharedPreferencesProvider.future);
  await container.read(canVibrateProvider.future);
  await container.read(packageInfoProvider.future);
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform);
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  analytics.setAnalyticsCollectionEnabled(true);
  // Not awaited: it asks for the notifications permission, and the first screen
  // has to show behind that dialog instead of an empty window.
  container.read(notificationsServiceProvider).start();
  runApp(UncontrolledProviderScope(
      container: container, child: App(analytics: analytics)));
}
