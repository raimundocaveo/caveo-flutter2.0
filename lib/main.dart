import 'dart:async';

import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart' as datadog;
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'config/config_provider.dart';
import 'core/core.dart';
import 'firebase_options.dart';
import 'shared/app_module.dart';
import 'shared/services/logger/logger.dart';
import 'support/remote_config/remote_config_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicialize o ConfigProvider antes de qualquer acesso a configs
  ConfigProvider.init();

  // Obtenha o ambiente atual da configuração

  // Inicialize o Datadog com a configuração correta para o ambiente
  try {
    await DatadogManager.instance.initialize(
      DatadogConfig.fromAppConfig(ConfigProvider.instance),
    );
  } on Exception catch (e, s) {
    // Não quebre o app se o Datadog falhar
    debugPrint('Erro ao inicializar Datadog: $e\n$s');
  }

  await Firebase.initializeApp(
    name: 'caveo',
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final remoteConfig = RemoteConfigProvider.instance;

  await remoteConfig.initialize();

  await datadog.DatadogSdk.runApp(
      datadogConfiguration(), datadog.TrackingConsent.granted, () async {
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

datadog.DatadogConfiguration datadogConfiguration() {
  final configuration = datadog.DatadogConfiguration(
    clientToken: ConfigProvider.instance.datadogClientToken,
    env: ConfigProvider.instance.env.name,
    site: datadog.DatadogSite.us1,
    nativeCrashReportEnabled: true,
    loggingConfiguration: datadog.DatadogLoggingConfiguration(),
    rumConfiguration: datadog.DatadogRumConfiguration(
      applicationId: ConfigProvider.instance.datadogApplicationId,
    ),
    firstPartyHosts: ['caveo.com.br'],
  );

  return configuration;
}
