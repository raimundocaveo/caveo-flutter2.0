import 'package:caveo/config/environment.dart';
import 'package:caveo/core/datadog/datadog_config.dart';
import 'package:caveo/core/datadog/datadog_environment.dart';
import 'package:caveo/core/datadog/datadog_manager.dart';
import 'package:flutter_test/flutter_test.dart';

DatadogConfig buildMockConfig() {
  final appConfig = AppConfig(
    env: Environment.local,
    baseUrl: Uri.parse('http://localhost:3000/api'),
    baseAdminUrl: Uri.parse('http://localhost:3000/admin'),
    apiKeyFaceRecon: 'key-local',
    datadogClientToken: 'datadogClientToken',
    datadogApplicationId: 'datadogApplicationId',
    cognitoClientId: 'cognitoClientId',
    ipInfoToken: 'ipInfoToken',
  );
  final envConfig = Environment.local.datadogConfig;
  return DatadogConfig(
    clientToken: 'datadogClientToken',
    applicationId: 'datadogApplicationId',
    appConfig: appConfig,
    serviceName: 'service',
    version: '1.0.0',
    environmentConfig: envConfig,
  );
}

void main() {
  group('DatadogManager', () {
    test('inicializa apenas uma vez', () async {
      final manager = DatadogManager.instance;
      final config = buildMockConfig();
      await manager.initialize(config);
      expect(manager.config, equals(config));
      // Tenta inicializar novamente
      final config2 = buildMockConfig();
      await manager.initialize(config2);
      // Continua com o primeiro config
      expect(manager.config, equals(config));
    });

    test('logInfo e logDebug não lançam erro', () async {
      final manager = DatadogManager.instance;
      final config = buildMockConfig();
      await manager.initialize(config);
      expect(() => manager.logInfo('mensagem'), returnsNormally);
      expect(() => manager.logDebug('mensagem'), returnsNormally);
    });

    test('startView e stopView não lançam erro', () async {
      final manager = DatadogManager.instance;
      final config = buildMockConfig();
      await manager.initialize(config);
      expect(() => manager.startView('view'), returnsNormally);
      expect(() => manager.stopView('view'), returnsNormally);
    });
  });
}
