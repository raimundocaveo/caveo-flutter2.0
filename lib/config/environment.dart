/// Enum que representa os ambientes suportados pelo app.
/// Use para diferenciar configurações de dev, stage e produção.
// Suporta todos os flavors usados no projeto
enum Environment {
  local,
  develop,
  sandbox,
  staging,
  production,
}

/// Classe principal de configuração do app.
/// Carrega variáveis de ambiente via dart-define e valida os dados.
class AppConfig {
  /// Ambiente atual
  final Environment env;

  /// URL base da API
  final Uri baseUrl;

  /// URL base do admin
  final Uri baseAdminUrl;

  /// Chave principal de API (Face Recon)
  final String apiKeyFaceRecon;

  /// Token do cliente do DataDog
  final String datadogClientToken;

  /// ID da aplicação do DataDog
  final String datadogApplicationId;

  /// ID do cliente do Cognito
  final String cognitoClientId;

  /// Token do IP Info
  final String ipInfoToken;

  /// Construtor da configuração
  const AppConfig({
    required this.env,
    required this.baseUrl,
    required this.baseAdminUrl,
    required this.apiKeyFaceRecon,
    required this.datadogClientToken,
    required this.datadogApplicationId,
    required this.cognitoClientId,
    required this.ipInfoToken,
  });

  /// Cria configuração a partir de um Map (ex: JSON)
  factory AppConfig.fromMap(Map<String, dynamic> map) {
    final envStr = map['ENV']?.toString().toLowerCase() ?? 'develop';
    final base = map['BASE_URL'] ?? '';
    final baseAdmin = map['BASE_ADMIN_URL'] ?? '';
    final keyFaceRecon = map['API_KEY_FACE_RECON'] ?? '';
    final datadogClientToken = map['DD_CLIENT_TOKEN'] ?? '';
    final datadogApplicationId = map['DD_RUM_APPLICATION_ID'] ?? '';
    final cognitoClientId = map['COGNITO_CLIENT_ID'] ?? '';
    final ipInfoToken = map['IP_INFO_TOKEN'] ?? '';

    final env = Environment.values.firstWhere(
      (e) => e.name.toLowerCase() == envStr,
      orElse: () => Environment.develop,
    );

    return AppConfig(
      env: env,
      baseUrl: Uri.parse(base),
      baseAdminUrl: Uri.parse(baseAdmin),
      apiKeyFaceRecon: keyFaceRecon,
      datadogClientToken: datadogClientToken,
      datadogApplicationId: datadogApplicationId,
      cognitoClientId: cognitoClientId,
      ipInfoToken: ipInfoToken,
    );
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
      'prod'
    ];
    if (!validEnvs.contains(env.name)) {
      throw StateError('Env inválido: ${env.name}');
    }
    if (!baseUrl.hasScheme || !baseUrl.hasAuthority) {
      throw StateError('BASE_URL inválida: $baseUrl');
    }
    if (!baseAdminUrl.hasScheme || !baseAdminUrl.hasAuthority) {
      throw StateError(
        'BASE_ADMIN_URL inválida: $baseAdminUrl',
      );
    }
    if (apiKeyFaceRecon.isEmpty || apiKeyFaceRecon.length < 20) {
      throw StateError(
        'API_KEY_FACE_RECON suspeita (vazia/curta).',
      );
    }
    if (datadogClientToken.isEmpty || datadogClientToken.length < 20) {
      throw StateError(
        'DD_CLIENT_TOKEN inválida: $datadogClientToken',
      );
    }
    if (datadogApplicationId.isEmpty || datadogApplicationId.length < 20) {
      throw StateError(
        'DD_RUM_APPLICATION_ID inválida: $datadogApplicationId',
      );
    }
    if (cognitoClientId.isEmpty || cognitoClientId.length < 20) {
      throw StateError(
        'COGNITO_CLIENT_ID inválido: $cognitoClientId',
      );
    }
    if (ipInfoToken.isEmpty || ipInfoToken.length < 20) {
      throw StateError(
        'IP_INFO_TOKEN inválido: $ipInfoToken',
      );
    }
  }

  /// Cria configuração a partir das variáveis passadas via dart-define
  static AppConfig fromDartDefine() {
    const envStr = String.fromEnvironment(
      'ENV',
      defaultValue: 'dev',
    );
    const base = String.fromEnvironment('BASE_URL');
    const baseAdmin = String.fromEnvironment('BASE_ADMIN_URL');
    const keyFaceRecon = String.fromEnvironment(
      'API_KEY_FACE_RECON',
    );
    const datadogClientToken = String.fromEnvironment('DD_CLIENT_TOKEN');
    const datadogApplicationId =
        String.fromEnvironment('DD_RUM_APPLICATION_ID');
    const cognitoClientId = String.fromEnvironment('COGNITO_CLIENT_ID');
    const ipInfoToken = String.fromEnvironment('IP_INFO_TOKEN');
    final env = Environment.values.firstWhere(
      (e) => e.name.toLowerCase() == envStr.toLowerCase(),
      orElse: () => Environment.develop,
    );

    final config = AppConfig(
      env: env,
      baseUrl: Uri.parse(base),
      baseAdminUrl: Uri.parse(baseAdmin),
      apiKeyFaceRecon: keyFaceRecon,
      datadogClientToken: datadogClientToken,
      datadogApplicationId: datadogApplicationId,
      cognitoClientId: cognitoClientId,
      ipInfoToken: ipInfoToken,
    );
    config.validate();
    return config;
  }
}
