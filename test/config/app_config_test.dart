import 'package:caveo/config/environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig.fromMap', () {
    test('cria configuração válida para production', () {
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

    test('cria configuração válida para local', () {
      final map = {
        'ENV': 'local',
        'BASE_URL': 'http://localhost:3000',
        'BASE_ADMIN_URL': 'http://localhost:3001',
        'API_KEY_FACE_RECON': 'LOCAL_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.local);
      expect(config.baseUrl.toString(), 'http://localhost:3000');
      expect(config.baseAdminUrl.toString(), 'http://localhost:3001');
      expect(config.apiKeyFaceRecon, 'LOCAL_xxxxxxxxxxxxxxxxxxxxx');
    });

    test('cria configuração válida para develop', () {
      final map = {
        'ENV': 'develop',
        'BASE_URL': 'https://api.develop.example.com',
        'BASE_ADMIN_URL': 'https://admin.develop.example.com',
        'API_KEY_FACE_RECON': 'DEVELOP_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.develop);
      expect(config.baseUrl.toString(), 'https://api.develop.example.com');
      expect(
        config.baseAdminUrl.toString(),
        'https://admin.develop.example.com',
      );
      expect(config.apiKeyFaceRecon, 'DEVELOP_xxxxxxxxxxxxxxxxxxxxx');
    });

    test('cria configuração válida para sandbox', () {
      final map = {
        'ENV': 'sandbox',
        'BASE_URL': 'https://api.sandbox.example.com',
        'BASE_ADMIN_URL': 'https://admin.sandbox.example.com',
        'API_KEY_FACE_RECON': 'SANDBOX_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.sandbox);
      expect(config.baseUrl.toString(), 'https://api.sandbox.example.com');
      expect(
        config.baseAdminUrl.toString(),
        'https://admin.sandbox.example.com',
      );
      expect(config.apiKeyFaceRecon, 'SANDBOX_xxxxxxxxxxxxxxxxxxxxx');
    });

    test('cria configuração válida para staging', () {
      final map = {
        'ENV': 'staging',
        'BASE_URL': 'https://api.staging.example.com',
        'BASE_ADMIN_URL': 'https://admin.staging.example.com',
        'API_KEY_FACE_RECON': 'STAGING_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.staging);
      expect(config.baseUrl.toString(), 'https://api.staging.example.com');
      expect(
        config.baseAdminUrl.toString(),
        'https://admin.staging.example.com',
      );
      expect(config.apiKeyFaceRecon, 'STAGING_xxxxxxxxxxxxxxxxxxxxx');
    });

    test('usa defaults seguros se campos ausentes', () {
      final map = <String, dynamic>{};
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.develop);
      expect(config.baseUrl.toString(), '');
      expect(config.baseAdminUrl.toString(), '');
      expect(config.apiKeyFaceRecon, '');
    });

    test('valida configuração válida não lança exceção', () {
      final map = {
        'ENV': 'production',
        'BASE_URL': 'https://api.production.example.com',
        'BASE_ADMIN_URL': 'https://admin.caveo.com.br',
        'BASE_API_BANKING_ACCOUNTS':
            'https://api.production.example.com/caveo-banking-accounts',
        'BASE_API_BANKING_TRANSFERS':
            'https://api.production.example.com/caveo-banking-transactions',
        'BASE_API_COMMUNICATION_SERVICE':
            'https://api.production.example.com/communication-service',
        'BASE_API_PAINEL_ADMIN_API':
            'https://api.production.example.com/painel-admin-api/api',
        'BASE_API_ACCOUNTING':
            'https://api.production.example.com/caveo-accounting',
        'API_KEY_FACE_RECON': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION':
            'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'API_KEY_OCR': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'API_KEY_DEVICE_SCAN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'COGNITO_CLIENT_ID': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'IP_INFO_TOKEN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'DD_CLIENT_TOKEN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'DD_RUM_APPLICATION_ID': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(() => config.validate(), returnsNormally);
    });

    test('env inválido cai no default dev', () {
      final map = {
        'ENV': 'invalid',
        'BASE_URL': 'https://api.production.example.com',
        'BASE_ADMIN_URL': 'https://admin.caveo.com.br',
        'BASE_API_BANKING_ACCOUNTS':
            'https://api.production.example.com/caveo-banking-accounts',
        'BASE_API_BANKING_TRANSFERS':
            'https://api.production.example.com/caveo-banking-transactions',
        'BASE_API_COMMUNICATION_SERVICE':
            'https://api.production.example.com/communication-service',
        'BASE_API_PAINEL_ADMIN_API':
            'https://api.production.example.com/painel-admin-api/api',
        'BASE_API_ACCOUNTING':
            'https://api.production.example.com/caveo-accounting',
        'API_KEY_FACE_RECON': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION':
            'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'API_KEY_OCR': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'API_KEY_DEVICE_SCAN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'COGNITO_CLIENT_ID': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'IP_INFO_TOKEN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'DD_CLIENT_TOKEN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'DD_RUM_APPLICATION_ID': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.develop);
      expect(() => config.validate(), returnsNormally);
    });

    test('valida configuração inválida lança exceção de baseUrl', () {
      final map = {
        'ENV': 'production',
        'BASE_URL': 'invalid-url',
        'BASE_ADMIN_URL': 'https://admin.caveo.com.br',
        'API_KEY_FACE_RECON': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(() => config.validate(), throwsStateError);
    });

    test('valida configuração inválida lança exceção de baseAdminUrl', () {
      final map = {
        'ENV': 'production',
        'BASE_URL': 'https://api.production.example.com',
        'BASE_ADMIN_URL': 'invalid-url',
        'API_KEY_FACE_RECON': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(() => config.validate(), throwsStateError);
    });

    test('valida configuração inválida lança exceção de.apiKeyFaceRecon', () {
      final map = {
        'ENV': 'production',
        'BASE_URL': 'https://api.production.example.com',
        'BASE_ADMIN_URL': 'https://admin.caveo.com.br',
        'API_KEY_FACE_RECON': '',
      };
      final config = AppConfig.fromMap(map);
      expect(() => config.validate(), throwsStateError);
    });
  });
}
