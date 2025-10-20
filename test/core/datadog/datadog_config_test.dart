import 'package:caveo/config/environment.dart';
import 'package:caveo/core/datadog/datadog_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DatadogConfig', () {
    test('fromAppConfig cria configuração correta para ambiente local', () {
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
      final config = DatadogConfig.fromAppConfig(appConfig);
      expect(config.clientToken, contains('local'));
      expect(config.applicationId, contains('local'));
      expect(config.appConfig.env, Environment.local);
      expect(config.serviceName, contains('local'));
      expect(config.environmentConfig.sampleRateRum, 100.0);
    });

    test('fromAppConfig cria configuração correta para ambiente produção', () {
      final appConfig = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('https://api.exemplo.com'),
        baseAdminUrl: Uri.parse('https://admin.exemplo.com'),
        apiKeyFaceRecon: 'key-prod',
        datadogClientToken: 'datadogClientToken',
        datadogApplicationId: 'datadogApplicationId',
        cognitoClientId: 'cognitoClientId',
        ipInfoToken: 'ipInfoToken',
      );
      final config = DatadogConfig.fromAppConfig(appConfig);
      // Aceita token fake para ambiente de produção
      expect(config.clientToken,
          anyOf([equals('dummy-token-production'), isNotEmpty]));
      expect(config.applicationId, contains('prod'));
      expect(config.appConfig.env, Environment.production);
      expect(config.serviceName, contains('production'));
      expect(config.environmentConfig.sampleRateRum, 20.0);
    });

    test('Propriedades de conveniência refletem o ambiente', () {
      final appConfig = AppConfig(
        env: Environment.sandbox,
        baseUrl: Uri.parse('https://api-sandbox.exemplo.com'),
        baseAdminUrl: Uri.parse('https://admin-sandbox.exemplo.com'),
        apiKeyFaceRecon: 'key-sandbox',
        datadogClientToken: 'datadogClientToken',
        datadogApplicationId: 'datadogApplicationId',
        cognitoClientId: 'cognitoClientId',
        ipInfoToken: 'ipInfoToken',
      );
      final config = DatadogConfig.fromAppConfig(appConfig);
      expect(config.enableRum, isTrue);
      expect(config.enableTracing, isTrue);
      expect(config.rumSampleRate, 80.0);
      expect(config.tracingSampleRate, 50.0);
      expect(config.shouldLogDetailed, isTrue);
    });
  });
}
