import 'dart:async';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widam/src/features/notifications/application/notifications_service.dart';
import 'package:widam/src/global_providers/global_providers.dart';
import 'package:widam/src/riverpod_observer.dart';

import 'src/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Riverpod 3 retries failed providers automatically; keep the old
  // behaviour so API errors surface immediately instead of being retried.
  final container = ProviderContainer(
    observers: [RiverpodObserver()],
    retry: (retryCount, error) => null,
  );
  await container.read(sharedPreferencesProvider.future);
  await container.read(canVibrateProvider.future);
  await container.read(packageInfoProvider.future);
  await container.read(notificationsServiceProvider).init();
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  analytics.setAnalyticsCollectionEnabled(true);
  runApp(UncontrolledProviderScope(
      container: container, child: App(analytics: analytics)));
}


// تغيير اللغة في اول صفحة

// في صفحة الضيوف و تعديل الضيف تثبيت الرقم  من جهته

// انتبه عال sample data في ال templates 

// اضافة صورة لل confirm او decline في حال رجعت

// الغاء زر التعديل في ال templates 

// تعديل الخطوط للعربية و التأكيد

// اضافة مسافة guests cards 

// تعديل ضيف من الاكسل انتباه للغة العريبة في الرقم

// جهات الاتصال ايضا 

// اضافة ضيف من جهات الاتصال لا استطيع اضافة مقاعد اضافية له 

// في المعاينة لا تظهر اسمه ال tamplate كليا عن التعديل 

// انتباه لل oncick  في تعيدل الضيف بعد انشاءه 

// اظهار تحميل بعد انشاء المناسبة بحيث يتم تأكيد ان الدعوات ارسلت

// الشيك ان اليدوي نفسه بس بدون QR و نمرر ال Guest invitee 

// تأكد من ال template الخاصة بالتذكير و قد تظهر صورة 