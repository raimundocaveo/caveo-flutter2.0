import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_uxcam/flutter_uxcam.dart';

import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'support/utils/constants.dart';

void main() async {
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(name: 'caveo', options: DefaultFirebaseOptions.currentPlatform);

    if (!kDebugMode) {
      await FlutterUxcam.optIntoSchematicRecordings();
      await FlutterUxcam.startWithKey(Constants.uxCamKey);
    }

    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    if (kDebugMode) await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(false);

    runApp(const AppModule());
  }, (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  });
}
