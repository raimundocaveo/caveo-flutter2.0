import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'config/config_provider.dart';
import 'core/core.dart';
import 'firebase_options.dart';
import 'shared/app_module.dart';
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

  runApp(const AppModule());
}
