import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'config/config_provider.dart';
import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'support/remote_config/remote_config_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa ambiente seguro
  ConfigProvider.init();

  await Firebase.initializeApp(
    name: 'caveo',
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final remoteConfig = RemoteConfigProvider.instance;
  await remoteConfig.initialize();

  if (kReleaseMode) {
    await SentryFlutter.init(
      (options) {
        options.dsn =
            'https://ed5be708a6bce354fddd99370355f81c@o4508336305340416.ingest.us.sentry.io/4508434287362048';
        options.tracesSampleRate = 1.0;
        options.profilesSampleRate = 1.0;
        options.sendDefaultPii = true;
      },
      appRunner: () => runApp(
        SentryWidget(
          child: const AppModule(),
        ),
      ),
    );
  } else {
    runApp(const AppModule());
  }
}
