import 'dart:async';

import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart' as datadog;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'config/config_provider.dart';
import 'core/datadog/datadog_config.dart';
import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'shared/services/logger/logger.dart';
import 'support/remote_config/remote_config_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicialize o ConfigProvider antes de qualquer acesso a configs
  ConfigProvider.init();

  await Firebase.initializeApp(
    name: 'caveo',
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await RemoteConfigProvider.instance.initialize();

  // Inicialize o Datadog com a configuração correta para o ambiente
  await datadog.DatadogSdk.runApp(
      DatadogConfig.configuration, datadog.TrackingConsent.granted, () async {
    LoggerService.initialize(
      config: EnvironmentConfig.createLoggerConfig(),
      datadogSdk: datadog.DatadogSdk.instance,
    );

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
