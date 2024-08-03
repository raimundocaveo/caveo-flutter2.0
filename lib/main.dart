import 'dart:async';

import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'support/remote_config/remote_config_provider.dart';
import 'support/utils/constants.dart';

void main() async {
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();

    await Firebase.initializeApp(name: 'caveo', options: DefaultFirebaseOptions.currentPlatform);

    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(kReleaseMode);

    if(kDebugMode){
      // In App Message Id
      final id = await FirebaseInstallations.instance.getId();
      debugPrint('Firebase Installation ID: ($id)');

      // Push Notification Token
      await Future.delayed(const Duration(seconds: 1));
      final fcmToken = await FirebaseMessaging.instance.getToken();
      debugPrint('Firebase FCM Token: ($fcmToken)');

      // One Signal Debug Log
      await OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
    }
    
    // OneSignal Setup
    OneSignal.initialize(Constants.oneSignalToken);

    // Remote Config
    final remoteConfig = RemoteConfigProvider.instance;
    await remoteConfig.initialize();

    runApp(const AppModule());
  }, (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  });
}
