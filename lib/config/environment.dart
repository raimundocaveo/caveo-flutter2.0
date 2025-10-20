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

  /// Construtor da configuração
  const AppConfig({
    required this.env,
    required this.baseUrl,
    required this.baseAdminUrl,
    required this.apiKeyFaceRecon,
  });

  /// Cria configuração a partir de um Map (ex: JSON)
  factory AppConfig.fromMap(Map<String, dynamic> map) {
    final envStr = map['ENV']?.toString().toLowerCase() ?? 'develop';
    final base = map['BASE_URL'] ?? '';
    final baseAdmin = map['BASE_ADMIN_URL'] ?? '';
    final keyFaceRecon = map['API_KEY_FACE_RECON'] ?? '';

    final env = Environment.values.firstWhere(
      (e) => e.name.toLowerCase() == envStr,
      orElse: () => Environment.develop,
    );

    return AppConfig(
      env: env,
      baseUrl: Uri.parse(base),
      baseAdminUrl: Uri.parse(baseAdmin),
      apiKeyFaceRecon: keyFaceRecon,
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

    final env = Environment.values.firstWhere(
      (e) => e.name.toLowerCase() == envStr.toLowerCase(),
      orElse: () => Environment.develop,
    );

    final config = AppConfig(
      env: env,
      baseUrl: Uri.parse(base),
      baseAdminUrl: Uri.parse(baseAdmin),
      apiKeyFaceRecon: keyFaceRecon,
    );
    config.validate();
    return config;
  }
}
