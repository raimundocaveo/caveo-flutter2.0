import 'dart:async';

import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '.env.dart' as env;
import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'shared/services/logger/logger.dart';
import 'shared/services/session_replay/session_replay.dart';
import 'support/remote_config/remote_config_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    name: 'caveo',
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final remoteConfig = RemoteConfigProvider.instance;

  await remoteConfig.initialize();

  await DatadogSdk.runApp(datadogConfiguration(), TrackingConsent.granted,
      () async {
    LoggerService.initialize(
      config: EnvironmentConfig.createLoggerConfig(),
      datadogSdk: DatadogSdk.instance,
    );

    SessionReplayService.instance.initialize();

    final packageInfo = await PackageInfo.fromPlatform();

    LoggerService.info(
      'Aplicativo inicializado com sucesso',
      metadata: LoggerMetadata(
        resource: 'ApplicationInitialization',
        request: {
          'environment': 'production',
          'version': packageInfo.version,
        },
        additionalData: {
          'action': 'app_initialization',
        },
      ),
    );

    runApp(const AppModule());
  });
}

DatadogConfiguration datadogConfiguration() {
  final configuration = DatadogConfiguration(
    clientToken: env.DD_CLIENT_TOKEN,
    env: env.ENVIRONMENT,
    site: DatadogSite.us1,
    nativeCrashReportEnabled: true,
    loggingConfiguration: DatadogLoggingConfiguration(),
    rumConfiguration: DatadogRumConfiguration(
      applicationId: env.DD_RUM_APPLICATION_ID,
    ),
    firstPartyHosts: ['caveo.com.br'],
  );

  return configuration;
}
