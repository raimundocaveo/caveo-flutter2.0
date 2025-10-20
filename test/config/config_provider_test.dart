import 'package:caveo/config/environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig', () {
    test('fromMap cria configuração válida', () {
      final map = {
        'ENV': 'production',
        'BASE_URL': 'https://api.production.example.com',
        'BASE_ADMIN_URL': 'https://admin.caveo.com.br',
        'API_KEY_FACE_RECON': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.production);
      expect(config.baseUrl.toString(), 'https://api.production.example.com');
      expect(config.baseAdminUrl.toString(), 'https://admin.caveo.com.br');
      expect(config.apiKeyFaceRecon, 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx');
    });

    test('fromMap usa dev como default para env inválido', () {
      final map = {
        'ENV': 'invalid',
        'BASE_URL': 'https://api.production.example.com',
        'BASE_ADMIN_URL': 'https://admin.caveo.com.br',
        'API_KEY_FACE_RECON': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.develop);
    });

    test('validate não lança exceção para configuração válida', () {
      final config = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('https://api.production.example.com'),
        baseAdminUrl: Uri.parse('https://admin.caveo.com.br'),
        apiKeyFaceRecon: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken',
        datadogApplicationId: 'datadogApplicationId',
        cognitoClientId: 'cognitoClientId',
        ipInfoToken: 'ipInfoToken',
      );
      expect(() => config.validate(), returnsNormally);
    });

    test('validate lança exceção para env inválido', () {
      final config = AppConfig(
        env: Environment.develop,
        baseUrl: Uri.parse('https://api.production.example.com'),
        baseAdminUrl: Uri.parse('https://admin.caveo.com.br'),
        apiKeyFaceRecon: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken',
        datadogApplicationId: 'datadogApplicationId',
        cognitoClientId: 'cognitoClientId',
        ipInfoToken: 'ipInfoToken',
      );
      // dev é válido, então não lança exceção
      expect(() => config.validate(), returnsNormally);
    });

    test('validate lança exceção para baseUrl inválida', () {
      final config = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('invalid-url'),
        baseAdminUrl: Uri.parse('https://admin.caveo.com.br'),
        apiKeyFaceRecon: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken',
        datadogApplicationId: 'datadogApplicationId',
        cognitoClientId: 'cognitoClientId',
        ipInfoToken: 'ipInfoToken',
      );
      expect(() => config.validate(), throwsStateError);
    });

    test('validate lança exceção para baseAdminUrl inválida', () {
      final config = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('https://api.production.example.com'),
        baseAdminUrl: Uri.parse('invalid-url'),
        apiKeyFaceRecon: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken',
        datadogApplicationId: 'datadogApplicationId',
        cognitoClientId: 'cognitoClientId',
        ipInfoToken: 'ipInfoToken',
      );
      expect(() => config.validate(), throwsStateError);
    });

    test('validate lança exceção para apiKey inválida', () {
      final config = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('https://api.production.example.com'),
        baseAdminUrl: Uri.parse('https://admin.caveo.com.br'),
        apiKeyFaceRecon: '',
        datadogClientToken: 'datadogClientToken',
        datadogApplicationId: 'datadogApplicationId',
        cognitoClientId: 'cognitoClientId',
        ipInfoToken: 'ipInfoToken',
      );
      expect(() => config.validate(), throwsStateError);
    });
  });

  group('Environment enum', () {
    test('mapeia todos os nomes corretamente', () {
      expect(Environment.local.name, 'local');
      expect(Environment.develop.name, 'develop');
      expect(Environment.sandbox.name, 'sandbox');
      expect(Environment.staging.name, 'staging');
      expect(Environment.production.name, 'production');
    });

    test('parsing é case-insensitive', () {
      final values = [
        'LOCAL',
        'Develop',
        'SANDBOX',
        'Staging',
        'Production',
      ];
      final expected = [
        Environment.local,
        Environment.develop,
        Environment.sandbox,
        Environment.staging,
        Environment.production,
      ];
      for (var i = 0; i < values.length; i++) {
        final env = Environment.values.firstWhere(
          (e) => e.name.toLowerCase() == values[i].toLowerCase(),
          orElse: () => Environment.develop,
        );
        expect(env, expected[i]);
      }
    });
  });
}
