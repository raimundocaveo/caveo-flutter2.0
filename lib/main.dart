import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'support/remote_config/remote_config_provider.dart';

void main() async {
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();

    await Firebase.initializeApp(
        name: 'caveo', options: DefaultFirebaseOptions.currentPlatform);

    // Remote Config
    final remoteConfig = RemoteConfigProvider.instance;
    await remoteConfig.initialize();

    if (kReleaseMode) { 
      await SentryFlutter.init(
        (options) {
          options.dsn = 'https://ed5be708a6bce354fddd99370355f81c@o4508336305340416.ingest.us.sentry.io/4508434287362048';
          options.tracesSampleRate = 1.0;
          options.profilesSampleRate = 1.0;
        },
        appRunner: () => runApp(const AppModule()),
      );
    } else {
      runApp(const AppModule());
    }
  }, (exception, stackTrace) {
    Sentry.captureException(exception, stackTrace: stackTrace);
  });
}
