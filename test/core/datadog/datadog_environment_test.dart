import 'package:caveo/config/environment.dart';
import 'package:caveo/core/datadog/datadog_environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Extensão Datadog do Environment', () {
    test('isProduction retorna verdadeiro apenas para produção', () {
      expect(Environment.production.isProduction, isTrue);
      expect(Environment.local.isProduction, isFalse);
      expect(Environment.develop.isProduction, isFalse);
      expect(Environment.sandbox.isProduction, isFalse);
      expect(Environment.staging.isProduction, isFalse);
    });

    test('isDevelopment retorna verdadeiro para local e develop', () {
      expect(Environment.local.isDevelopment, isTrue);
      expect(Environment.develop.isDevelopment, isTrue);
      expect(Environment.sandbox.isDevelopment, isFalse);
      expect(Environment.staging.isDevelopment, isFalse);
      expect(Environment.production.isDevelopment, isFalse);
    });

    test('isTesting retorna verdadeiro para sandbox e staging', () {
      expect(Environment.sandbox.isTesting, isTrue);
      expect(Environment.staging.isTesting, isTrue);
      expect(Environment.local.isTesting, isFalse);
      expect(Environment.develop.isTesting, isFalse);
      expect(Environment.production.isTesting, isFalse);
    });

    test('datadogConfig retorna configuração correta para cada ambiente', () {
      final configLocal = Environment.local.datadogConfig;
      expect(configLocal.sampleRateRum, 100.0);
      expect(configLocal.sampleRateTracing, 100.0);
      expect(configLocal.enableDetailedLogs, isTrue);
      expect(configLocal.enableRum, isTrue);
      expect(configLocal.enableTracing, isTrue);

      final configDevelop = Environment.develop.datadogConfig;
      expect(configDevelop.sampleRateRum, 100.0);
      expect(configDevelop.sampleRateTracing, 100.0);
      expect(configDevelop.enableDetailedLogs, isTrue);
      expect(configDevelop.enableRum, isTrue);
      expect(configDevelop.enableTracing, isTrue);

      final configSandbox = Environment.sandbox.datadogConfig;
      expect(configSandbox.sampleRateRum, 80.0);
      expect(configSandbox.sampleRateTracing, 50.0);
      expect(configSandbox.enableDetailedLogs, isTrue);
      expect(configSandbox.enableRum, isTrue);
      expect(configSandbox.enableTracing, isTrue);

      final configStaging = Environment.staging.datadogConfig;
      expect(configStaging.sampleRateRum, 50.0);
      expect(configStaging.sampleRateTracing, 30.0);
      expect(configStaging.enableDetailedLogs, isFalse);
      expect(configStaging.enableRum, isTrue);
      expect(configStaging.enableTracing, isTrue);

      final configProd = Environment.production.datadogConfig;
      expect(configProd.sampleRateRum, 20.0);
      expect(configProd.sampleRateTracing, 10.0);
      expect(configProd.enableDetailedLogs, isFalse);
      expect(configProd.enableRum, isTrue);
      expect(configProd.enableTracing, isTrue);
    });
  });
}
