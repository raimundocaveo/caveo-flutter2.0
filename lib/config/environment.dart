import 'package:flutter_kyc_qitech/flutter_kyc_qitech.dart';

/// Enum que representa os ambientes suportados pelo app.
/// Use para diferenciar configurações de dev, stage e produção.
// Suporta todos os flavors usados no projeto
enum Environment { local, develop, sandbox, staging, production }

/// Classe principal de configuração do app.
/// Carrega variáveis de ambiente via dart-define e valida os dados.
class AppConfig {
  /// Ambiente atual
  final Environment env;

  /// URL base da API
  final Uri baseUrl;

  /// URL base do admin
  final Uri baseAdminUrl;

  /// URL base do banking accounts
  final Uri bankingAccountsBaseURL;

  /// URL base do banking transactions
  final Uri bankingTransactionsBaseURL;

  /// URL base do communication service
  final Uri communicationServiceBaseURL;

  /// URL base do painel admin api
  final Uri painelAdminApiBaseURL;

  /// URL base do accounting
  final Uri accountingBaseURL;

  /// Chave principal de API (Face Recon)
  final String apiKeyFaceRecon;

  /// Chave principal de API (Device Scan)
  final String apiKeyDeviceScan;

  /// Chave principal de API (OCR)
  final String apiKeyOcr;

  /// Chave principal de API (Face Recon Account Authorization)
  final String apiKeyFaceReconAccountAuthorization;

  /// Token do cliente do DataDog
  final String datadogClientToken;

  /// ID da aplicação do DataDog
  final String datadogApplicationId;

  /// ID do cliente do Cognito
  final String cognitoClientId;

  /// Token do IP Info
  final String ipInfoToken;

  // Firebase Android configuration
  final String firebaseAndroidApiKey;
  final String firebaseAndroidAppId;
  final String firebaseAndroidMessagingSenderId;
  final String firebaseAndroidProjectId;
  final String firebaseAndroidStorageBucket;

  // Firebase iOS configuration
  final String firebaseIosApiKey;
  final String firebaseIosAppId;
  final String firebaseIosMessagingSenderId;
  final String firebaseIosProjectId;
  final String firebaseIosStorageBucket;
  final String firebaseIosBundleId;

  /// Construtor da configuração
  const AppConfig({
    required this.env,
    required this.baseUrl,
    required this.baseAdminUrl,
    required this.bankingAccountsBaseURL,
    required this.bankingTransactionsBaseURL,
    required this.communicationServiceBaseURL,
    required this.painelAdminApiBaseURL,
    required this.accountingBaseURL,
    required this.apiKeyFaceRecon,
    required this.apiKeyDeviceScan,
    required this.apiKeyOcr,
    required this.apiKeyFaceReconAccountAuthorization,
    required this.datadogClientToken,
    required this.datadogApplicationId,
    required this.cognitoClientId,
    required this.ipInfoToken,
    required this.firebaseAndroidApiKey,
    required this.firebaseAndroidAppId,
    required this.firebaseAndroidMessagingSenderId,
    required this.firebaseAndroidProjectId,
    required this.firebaseAndroidStorageBucket,
    required this.firebaseIosApiKey,
    required this.firebaseIosAppId,
    required this.firebaseIosMessagingSenderId,
    required this.firebaseIosProjectId,
    required this.firebaseIosStorageBucket,
    required this.firebaseIosBundleId,
  });

  /// Cria configuração a partir de um Map (ex: JSON)
  factory AppConfig.fromMap(Map<String, dynamic> map) {
    final envStr = map['ENV']?.toString().toLowerCase() ?? 'develop';
    final base = map['BASE_URL'] ?? '';
    final baseAdmin = map['BASE_ADMIN_URL'] ?? '';
    final bankingAccountsBaseURL = map['BASE_API_BANKING_ACCOUNTS'] ?? '';
    final bankingTransactionsBaseURL = map['BASE_API_BANKING_TRANSFERS'] ?? '';
    final communicationServiceBaseURL =
        map['BASE_API_COMMUNICATION_SERVICE'] ?? '';
    final painelAdminApiBaseURL = map['BASE_API_PAINEL_ADMIN_API'] ?? '';
    final accountingBaseURL = map['BASE_API_ACCOUNTING'] ?? '';
    final keyFaceRecon = map['API_KEY_FACE_RECON'] ?? '';
    final keyDeviceScan = map['API_KEY_DEVICE_SCAN'] ?? '';
    final keyOcr = map['API_KEY_OCR'] ?? '';
    final keyFaceReconAccountAuthorization = map['API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION'] ?? '';
    final datadogClientToken = map['DD_CLIENT_TOKEN'] ?? '';
    final datadogApplicationId = map['DD_RUM_APPLICATION_ID'] ?? '';
    final cognitoClientId = map['COGNITO_CLIENT_ID'] ?? '';
    final ipInfoToken = map['IP_INFO_TOKEN'] ?? '';

    // Firebase configuration
    final firebaseAndroidApiKey = map['FIREBASE_ANDROID_API_KEY'] ?? '';
    final firebaseAndroidAppId = map['FIREBASE_ANDROID_APP_ID'] ?? '';
    final firebaseAndroidMessagingSenderId =
        map['FIREBASE_ANDROID_MESSAGING_SENDER_ID'] ?? '';
    final firebaseAndroidProjectId = map['FIREBASE_ANDROID_PROJECT_ID'] ?? '';
    final firebaseAndroidStorageBucket =
        map['FIREBASE_ANDROID_STORAGE_BUCKET'] ?? '';
    final firebaseIosApiKey = map['FIREBASE_IOS_API_KEY'] ?? '';
    final firebaseIosAppId = map['FIREBASE_IOS_APP_ID'] ?? '';
    final firebaseIosMessagingSenderId =
        map['FIREBASE_IOS_MESSAGING_SENDER_ID'] ?? '';
    final firebaseIosProjectId = map['FIREBASE_IOS_PROJECT_ID'] ?? '';
    final firebaseIosStorageBucket = map['FIREBASE_IOS_STORAGE_BUCKET'] ?? '';
    final firebaseIosBundleId = map['FIREBASE_IOS_BUNDLE_ID'] ?? '';

    final env = Environment.values.firstWhere(
      (e) => e.name.toLowerCase() == envStr,
      orElse: () => Environment.develop,
    );

    return AppConfig(
      env: env,
      baseUrl: Uri.parse(base),
      baseAdminUrl: Uri.parse(baseAdmin),
      bankingAccountsBaseURL: Uri.parse(bankingAccountsBaseURL),
      bankingTransactionsBaseURL: Uri.parse(bankingTransactionsBaseURL),
      communicationServiceBaseURL: Uri.parse(communicationServiceBaseURL),
      painelAdminApiBaseURL: Uri.parse(painelAdminApiBaseURL),
      accountingBaseURL: Uri.parse(accountingBaseURL),
      apiKeyFaceRecon: keyFaceRecon,
      apiKeyDeviceScan: keyDeviceScan,
      apiKeyOcr: keyOcr,
      apiKeyFaceReconAccountAuthorization: keyFaceReconAccountAuthorization,
      datadogClientToken: datadogClientToken,
      datadogApplicationId: datadogApplicationId,
      cognitoClientId: cognitoClientId,
      ipInfoToken: ipInfoToken,
      firebaseAndroidApiKey: firebaseAndroidApiKey,
      firebaseAndroidAppId: firebaseAndroidAppId,
      firebaseAndroidMessagingSenderId: firebaseAndroidMessagingSenderId,
      firebaseAndroidProjectId: firebaseAndroidProjectId,
      firebaseAndroidStorageBucket: firebaseAndroidStorageBucket,
      firebaseIosApiKey: firebaseIosApiKey,
      firebaseIosAppId: firebaseIosAppId,
      firebaseIosMessagingSenderId: firebaseIosMessagingSenderId,
      firebaseIosProjectId: firebaseIosProjectId,
      firebaseIosStorageBucket: firebaseIosStorageBucket,
      firebaseIosBundleId: firebaseIosBundleId,
    );
  }

  /// Retorna o ambiente KYC Qitech baseado no ambiente atual.
  /// 
  /// - Ambientes local, develop e sandbox → sandbox
  /// - Ambientes staging e production → production
  CaaSEnvironment get qitechEnvironment {
    switch (env) {
      case Environment.local:
      case Environment.develop:
      case Environment.sandbox:
        return CaaSEnvironment.sandbox;
      case Environment.staging:
      case Environment.production:
        return CaaSEnvironment.production;
    }
  }

  /// Valida se os dados de ambiente estão corretos
  void validate() {
    const validEnvs = [
      'local',
      'develop',
      'sandbox',
      'staging',
      'production',
      'dev',
      'stage',
      'prod',
    ];
    if (!validEnvs.contains(env.name)) {
      throw StateError('Env inválido: ${env.name}');
    }
    if (!baseUrl.hasScheme || !baseUrl.hasAuthority) {
      throw StateError('BASE_URL inválida: $baseUrl');
    }
    if (!baseAdminUrl.hasScheme || !baseAdminUrl.hasAuthority) {
      throw StateError('BASE_ADMIN_URL inválida: $baseAdminUrl');
    }
    if (!bankingAccountsBaseURL.hasScheme ||
        !bankingAccountsBaseURL.hasAuthority) {
      throw StateError(
        'BASE_API_BANKING_ACCOUNTS inválida: $bankingAccountsBaseURL',
      );
    }
    if (!bankingTransactionsBaseURL.hasScheme ||
        !bankingTransactionsBaseURL.hasAuthority) {
      throw StateError(
        'BASE_API_BANKING_TRANSFERS inválida: $bankingTransactionsBaseURL',
      );
    }
    if (!communicationServiceBaseURL.hasScheme ||
        !communicationServiceBaseURL.hasAuthority) {
      throw StateError(
        'BASE_API_COMMUNICATION_SERVICE inválida: $communicationServiceBaseURL',
      );
    }
    if (!painelAdminApiBaseURL.hasScheme ||
        !painelAdminApiBaseURL.hasAuthority) {
      throw StateError(
        'BASE_API_PAINEL_ADMIN_API inválida: $painelAdminApiBaseURL',
      );
    }
    if (!accountingBaseURL.hasScheme || !accountingBaseURL.hasAuthority) {
      throw StateError('BASE_API_ACCOUNTING inválida: $accountingBaseURL');
    }
    if (apiKeyFaceRecon.isEmpty || apiKeyFaceRecon.length < 20) {
      throw StateError('API_KEY_FACE_RECON suspeita (vazia/curta).');
    }
    if (apiKeyDeviceScan.isEmpty || apiKeyDeviceScan.length < 20) {
      throw StateError('API_KEY_DEVICE_SCAN suspeita (vazia/curta).');
    }
    if (apiKeyOcr.isEmpty || apiKeyOcr.length < 20) {
      throw StateError('API_KEY_OCR suspeita (vazia/curta).');
    }
    if (apiKeyFaceReconAccountAuthorization.isEmpty || apiKeyFaceReconAccountAuthorization.length < 20) {
      throw StateError('API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION suspeita (vazia/curta).');
    }
    if (datadogClientToken.isEmpty || datadogClientToken.length < 20) {
      throw StateError('DD_CLIENT_TOKEN inválida: $datadogClientToken');
    }
    if (datadogApplicationId.isEmpty || datadogApplicationId.length < 20) {
      throw StateError('DD_RUM_APPLICATION_ID inválida: $datadogApplicationId');
    }
    if (cognitoClientId.isEmpty || cognitoClientId.length < 20) {
      throw StateError('COGNITO_CLIENT_ID inválido: $cognitoClientId');
    }
    if (ipInfoToken.isEmpty) {
      throw StateError('IP_INFO_TOKEN inválido: $ipInfoToken');
    }
  }

  /// Cria configuração a partir das variáveis passadas via dart-define
  static AppConfig fromDartDefine() {
    const envStr = String.fromEnvironment('ENV', defaultValue: 'dev');
    const base = String.fromEnvironment('BASE_URL');
    const baseAdmin = String.fromEnvironment('BASE_ADMIN_URL');
    const bankingAccountsBaseURL = String.fromEnvironment(
      'BASE_API_BANKING_ACCOUNTS',
    );
    const bankingTransactionsBaseURL = String.fromEnvironment(
      'BASE_API_BANKING_TRANSFERS',
    );
    const communicationServiceBaseURL = String.fromEnvironment(
      'BASE_API_COMMUNICATION_SERVICE',
    );
    const painelAdminApiBaseURL = String.fromEnvironment(
      'BASE_API_PAINEL_ADMIN_API',
    );
    const accountingBaseURL = String.fromEnvironment('BASE_API_ACCOUNTING');
    const keyFaceRecon = String.fromEnvironment('API_KEY_FACE_RECON');
    const keyDeviceScan = String.fromEnvironment('API_KEY_DEVICE_SCAN');
    const keyOcr = String.fromEnvironment('API_KEY_OCR');
    const keyFaceReconAccountAuthorization = String.fromEnvironment('API_KEY_FACE_RECON_ACCOUNT_AUTHORIZATION');
    const datadogClientToken = String.fromEnvironment('DD_CLIENT_TOKEN');
    const datadogApplicationId = String.fromEnvironment(
      'DD_RUM_APPLICATION_ID',
    );
    const cognitoClientId = String.fromEnvironment('COGNITO_CLIENT_ID');
    const ipInfoToken = String.fromEnvironment('IP_INFO_TOKEN');

    // Firebase configuration
    const firebaseAndroidApiKey = String.fromEnvironment(
      'FIREBASE_ANDROID_API_KEY',
    );
    const firebaseAndroidAppId = String.fromEnvironment(
      'FIREBASE_ANDROID_APP_ID',
    );
    const firebaseAndroidMessagingSenderId = String.fromEnvironment(
      'FIREBASE_ANDROID_MESSAGING_SENDER_ID',
    );
    const firebaseAndroidProjectId = String.fromEnvironment(
      'FIREBASE_ANDROID_PROJECT_ID',
    );
    const firebaseAndroidStorageBucket = String.fromEnvironment(
      'FIREBASE_ANDROID_STORAGE_BUCKET',
    );
    const firebaseIosApiKey = String.fromEnvironment('FIREBASE_IOS_API_KEY');
    const firebaseIosAppId = String.fromEnvironment('FIREBASE_IOS_APP_ID');
    const firebaseIosMessagingSenderId = String.fromEnvironment(
      'FIREBASE_IOS_MESSAGING_SENDER_ID',
    );
    const firebaseIosProjectId = String.fromEnvironment(
      'FIREBASE_IOS_PROJECT_ID',
    );
    const firebaseIosStorageBucket = String.fromEnvironment(
      'FIREBASE_IOS_STORAGE_BUCKET',
    );
    const firebaseIosBundleId = String.fromEnvironment(
      'FIREBASE_IOS_BUNDLE_ID',
    );

    final env = Environment.values.firstWhere(
      (e) => e.name.toLowerCase() == envStr.toLowerCase(),
      orElse: () => Environment.develop,
    );

    final config = AppConfig(
      env: env,
      baseUrl: Uri.parse(base),
      baseAdminUrl: Uri.parse(baseAdmin),
      bankingAccountsBaseURL: Uri.parse(bankingAccountsBaseURL),
      bankingTransactionsBaseURL: Uri.parse(bankingTransactionsBaseURL),
      communicationServiceBaseURL: Uri.parse(communicationServiceBaseURL),
      painelAdminApiBaseURL: Uri.parse(painelAdminApiBaseURL),
      accountingBaseURL: Uri.parse(accountingBaseURL),
      apiKeyFaceRecon: keyFaceRecon,
      apiKeyDeviceScan: keyDeviceScan,
      apiKeyOcr: keyOcr,
      apiKeyFaceReconAccountAuthorization: keyFaceReconAccountAuthorization,
      datadogClientToken: datadogClientToken,
      datadogApplicationId: datadogApplicationId,
      cognitoClientId: cognitoClientId,
      ipInfoToken: ipInfoToken,
      firebaseAndroidApiKey: firebaseAndroidApiKey,
      firebaseAndroidAppId: firebaseAndroidAppId,
      firebaseAndroidMessagingSenderId: firebaseAndroidMessagingSenderId,
      firebaseAndroidProjectId: firebaseAndroidProjectId,
      firebaseAndroidStorageBucket: firebaseAndroidStorageBucket,
      firebaseIosApiKey: firebaseIosApiKey,
      firebaseIosAppId: firebaseIosAppId,
      firebaseIosMessagingSenderId: firebaseIosMessagingSenderId,
      firebaseIosProjectId: firebaseIosProjectId,
      firebaseIosStorageBucket: firebaseIosStorageBucket,
      firebaseIosBundleId: firebaseIosBundleId,
    );
    config.validate();
    return config;
  }
}
