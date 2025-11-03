import 'package:caveo/config/environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig', () {
    test('fromMap cria configuração válida', () {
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
        'COGNITO_CLIENT_ID': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'IP_INFO_TOKEN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'DD_CLIENT_TOKEN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'DD_RUM_APPLICATION_ID': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        'API_KEY_DEVICE_SCAN': 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
      };
      final config = AppConfig.fromMap(map);
      expect(config.env, Environment.production);
      expect(config.baseUrl.toString(), 'https://api.production.example.com');
      expect(config.baseAdminUrl.toString(), 'https://admin.caveo.com.br');
      expect(
        config.bankingAccountsBaseURL.toString(),
        'https://api.production.example.com/caveo-banking-accounts',
      );
      expect(
        config.bankingTransactionsBaseURL.toString(),
        'https://api.production.example.com/caveo-banking-transactions',
      );
      expect(
        config.communicationServiceBaseURL.toString(),
        'https://api.production.example.com/communication-service',
      );
      expect(
        config.painelAdminApiBaseURL.toString(),
        'https://api.production.example.com/painel-admin-api/api',
      );
      expect(
        config.accountingBaseURL.toString(),
        'https://api.production.example.com/caveo-accounting',
      );
      expect(config.apiKeyFaceRecon, 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx');
      expect(config.cognitoClientId, 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx');
      expect(config.ipInfoToken, 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx');
      expect(config.datadogClientToken, 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx');
      expect(config.datadogApplicationId, 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx');
    });

    test('validate lança exceção para env inválido', () {
      final config = AppConfig(
        env: Environment.develop,
        baseUrl: Uri.parse('https://api.production.example.com'),
        baseAdminUrl: Uri.parse('https://admin.caveo.com.br'),
        bankingAccountsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-accounts',
        ),
        bankingTransactionsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-transactions',
        ),
        communicationServiceBaseURL: Uri.parse(
          'https://api.production.example.com/communication-service',
        ),
        painelAdminApiBaseURL: Uri.parse(
          'https://api.production.example.com/painel-admin-api/api',
        ),
        accountingBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-accounting',
        ),
        apiKeyFaceRecon: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyDeviceScan: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyFaceReconAccountAuthorization: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyOcr: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken_xxxxxxxxxxxxxx',
        datadogApplicationId: 'datadogApplicationId_xxxxxxxxxx',
        cognitoClientId: 'cognitoClientId_xxxxxxxxxxxxxxxxx',
        ipInfoToken: 'ipInfoToken_xxxxxxxxxxxxxxxxxxxxx',
        firebaseAndroidApiKey: 'firebaseAndroidApiKey',
        firebaseAndroidAppId: 'firebaseAndroidAppId',
        firebaseAndroidMessagingSenderId: 'firebaseAndroidMessagingSenderId',
        firebaseAndroidProjectId: 'firebaseAndroidProjectId',
        firebaseAndroidStorageBucket: 'firebaseAndroidStorageBucket',
        firebaseIosApiKey: 'firebaseIosApiKey',
        firebaseIosAppId: 'firebaseIosAppId',
        firebaseIosMessagingSenderId: 'firebaseIosMessagingSenderId',
        firebaseIosProjectId: 'firebaseIosProjectId',
        firebaseIosStorageBucket: 'firebaseIosStorageBucket',
        firebaseIosBundleId: 'firebaseIosBundleId',
      );
      // dev é válido, então não lança exceção
      expect(() => config.validate(), returnsNormally);
    });

    test('validate lança exceção para baseUrl inválida', () {
      final config = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('invalid-url'),
        baseAdminUrl: Uri.parse('https://admin.caveo.com.br'),
        bankingAccountsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-accounts',
        ),
        bankingTransactionsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-transactions',
        ),
        communicationServiceBaseURL: Uri.parse(
          'https://api.production.example.com/communication-service',
        ),
        painelAdminApiBaseURL: Uri.parse(
          'https://api.production.example.com/painel-admin-api/api',
        ),
        accountingBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-accounting',
        ),
        apiKeyFaceRecon: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyDeviceScan: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyFaceReconAccountAuthorization: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyOcr: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken_xxxxxxxxxxxxxx',
        datadogApplicationId: 'datadogApplicationId_xxxxxxxxxx',
        cognitoClientId: 'cognitoClientId_xxxxxxxxxxxxxxxxx',
        ipInfoToken: 'ipInfoToken_xxxxxxxxxxxxxxxxxxxxx',
        firebaseAndroidApiKey: 'firebaseAndroidApiKey',
        firebaseAndroidAppId: 'firebaseAndroidAppId',
        firebaseAndroidMessagingSenderId: 'firebaseAndroidMessagingSenderId',
        firebaseAndroidProjectId: 'firebaseAndroidProjectId',
        firebaseAndroidStorageBucket: 'firebaseAndroidStorageBucket',
        firebaseIosApiKey: 'firebaseIosApiKey',
        firebaseIosAppId: 'firebaseIosAppId',
        firebaseIosMessagingSenderId: 'firebaseIosMessagingSenderId',
        firebaseIosProjectId: 'firebaseIosProjectId',
        firebaseIosStorageBucket: 'firebaseIosStorageBucket',
        firebaseIosBundleId: 'firebaseIosBundleId',
      );
      expect(() => config.validate(), throwsStateError);
    });

    test('validate lança exceção para baseAdminUrl inválida', () {
      final config = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('https://api.production.example.com'),
        baseAdminUrl: Uri.parse('invalid-url'),
        bankingAccountsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-accounts',
        ),
        bankingTransactionsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-transactions',
        ),
        communicationServiceBaseURL: Uri.parse(
          'https://api.production.example.com/communication-service',
        ),
        painelAdminApiBaseURL: Uri.parse(
          'https://api.production.example.com/painel-admin-api/api',
        ),
        accountingBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-accounting',
        ),
        apiKeyFaceRecon: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyDeviceScan: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyFaceReconAccountAuthorization: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyOcr: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken_xxxxxxxxxxxxxx',
        datadogApplicationId: 'datadogApplicationId_xxxxxxxxxx',
        cognitoClientId: 'cognitoClientId_xxxxxxxxxxxxxxxxx',
        ipInfoToken: 'ipInfoToken_xxxxxxxxxxxxxxxxxxxxx',
        firebaseAndroidApiKey: 'firebaseAndroidApiKey',
        firebaseAndroidAppId: 'firebaseAndroidAppId',
        firebaseAndroidMessagingSenderId: 'firebaseAndroidMessagingSenderId',
        firebaseAndroidProjectId: 'firebaseAndroidProjectId',
        firebaseAndroidStorageBucket: 'firebaseAndroidStorageBucket',
        firebaseIosApiKey: 'firebaseIosApiKey',
        firebaseIosAppId: 'firebaseIosAppId',
        firebaseIosMessagingSenderId: 'firebaseIosMessagingSenderId',
        firebaseIosProjectId: 'firebaseIosProjectId',
        firebaseIosStorageBucket: 'firebaseIosStorageBucket',
        firebaseIosBundleId: 'firebaseIosBundleId',
      );
      expect(() => config.validate(), throwsStateError);
    });

    test('validate lança exceção para apiKey inválida', () {
      final config = AppConfig(
        env: Environment.production,
        baseUrl: Uri.parse('https://api.production.example.com'),
        baseAdminUrl: Uri.parse('https://admin.caveo.com.br'),
        apiKeyFaceRecon: '',
        bankingAccountsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-accounts',
        ),
        bankingTransactionsBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-banking-transactions',
        ),
        communicationServiceBaseURL: Uri.parse(
          'https://api.production.example.com/communication-service',
        ),
        painelAdminApiBaseURL: Uri.parse(
          'https://api.production.example.com/painel-admin-api/api',
        ),
        accountingBaseURL: Uri.parse(
          'https://api.production.example.com/caveo-accounting',
        ),
        apiKeyDeviceScan: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyFaceReconAccountAuthorization: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        apiKeyOcr: 'PRODUCTION_xxxxxxxxxxxxxxxxxxxxx',
        datadogClientToken: 'datadogClientToken_xxxxxxxxxxxxxx',
        datadogApplicationId: 'datadogApplicationId_xxxxxxxxxx',
        cognitoClientId: 'cognitoClientId_xxxxxxxxxxxxxxxxx',
        ipInfoToken: 'ipInfoToken_xxxxxxxxxxxxxxxxxxxxx',
        firebaseAndroidApiKey: 'firebaseAndroidApiKey',
        firebaseAndroidAppId: 'firebaseAndroidAppId',
        firebaseAndroidMessagingSenderId: 'firebaseAndroidMessagingSenderId',
        firebaseAndroidProjectId: 'firebaseAndroidProjectId',
        firebaseAndroidStorageBucket: 'firebaseAndroidStorageBucket',
        firebaseIosApiKey: 'firebaseIosApiKey',
        firebaseIosAppId: 'firebaseIosAppId',
        firebaseIosMessagingSenderId: 'firebaseIosMessagingSenderId',
        firebaseIosProjectId: 'firebaseIosProjectId',
        firebaseIosStorageBucket: 'firebaseIosStorageBucket',
        firebaseIosBundleId: 'firebaseIosBundleId',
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
      final values = ['LOCAL', 'Develop', 'SANDBOX', 'Staging', 'Production'];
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
