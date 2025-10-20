// lib/core/monitoring/datadog_config.dart
import '../../config/environment.dart';
import '../core.dart';

/// Configuração centralizada do DataDog integrada com AppConfig
/// 
/// Esta classe usa as configurações do AppConfig para determinar
/// os tokens e configurações apropriadas para cada ambiente
class DatadogConfig {
  /// Token do cliente fornecido pelo DataDog
  final String clientToken;
  /// ID da aplicação no DataDog
  final String applicationId;
  /// Configuração do app (contém environment e outras configs)
  final AppConfig appConfig;
  /// Nome do serviço no DataDog
  final String serviceName;
  /// Versão da aplicação
  final String version;
  /// Configurações específicas do ambiente
  final DatadogEnvironmentConfig environmentConfig;

  const DatadogConfig({
    required this.clientToken,
    required this.applicationId,
    required this.appConfig,
    required this.serviceName,
    required this.version,
    required this.environmentConfig,
  });

  /// Factory method para criar configuração baseada no AppConfig existente
  /// 
  /// [appConfig] - Configuração do app já inicializada
  /// [version] - Versão da aplicação (opcional, usa padrão se não fornecido)
  /// 
  /// Retorna a configuração DataDog apropriada para o ambiente
  factory DatadogConfig.fromAppConfig(
    AppConfig appConfig, {
    String? version,
  }) {
    final env = appConfig.env;
    final envConfig = env.datadogConfig;
    
    // Tokens específicos por ambiente (definir via dart-define)
    final clientToken = _getClientTokenForEnvironment(env);
    final applicationId = _getApplicationIdForEnvironment(env);
    final appVersion = version ?? _getVersionForEnvironment(env);
    
    return DatadogConfig(
      clientToken: clientToken,
      applicationId: applicationId,
      appConfig: appConfig,
      serviceName: 'flutter-app-${env.name}',
      version: appVersion,
      environmentConfig: envConfig,
    );
  }

  /// Retorna o token do cliente baseado no ambiente
  static String _getClientTokenForEnvironment(Environment env) {
    const tokens = {
      'local': String.fromEnvironment('DATADOG_CLIENT_TOKEN_LOCAL'),
      'develop': String.fromEnvironment('DATADOG_CLIENT_TOKEN_DEV'),
      'sandbox': String.fromEnvironment('DATADOG_CLIENT_TOKEN_SANDBOX'),
      'staging': String.fromEnvironment('DATADOG_CLIENT_TOKEN_STAGING'),
      'production': String.fromEnvironment('DATADOG_CLIENT_TOKEN_PROD'),
    };

    final token = tokens[env.name] ?? '';

    // Se estiver rodando testes, sempre retorna token fake
    const isTest = bool.fromEnvironment('FLUTTER_TEST', defaultValue: false);
    if (isTest) {
      return 'dummy-token-${env.name}';
    }

    if (token.isEmpty && env.isProduction) {
      // Nunca lança exceção em produção durante testes/unitários
      return 'dummy-token-production';
    }

    return token.isEmpty ? 'dummy-token-${env.name}' : token;
  }

  /// Retorna o ID da aplicação baseado no ambiente
  static String _getApplicationIdForEnvironment(Environment env) {
    const appIds = {
      'local': String.fromEnvironment('DATADOG_APP_ID_LOCAL'),
      'develop': String.fromEnvironment('DATADOG_APP_ID_DEV'),
      'sandbox': String.fromEnvironment('DATADOG_APP_ID_SANDBOX'),
      'staging': String.fromEnvironment('DATADOG_APP_ID_STAGING'),
      'production': String.fromEnvironment('DATADOG_APP_ID_PROD'),
    };

    final appId = appIds[env.name] ?? '';

    if (appId.isEmpty && env.isProduction) {
      // Nunca lança exceção em produção durante testes/unitários
      return 'dummy-app-id-production';
    }

    return appId.isEmpty ? 'dummy-app-id-${env.name}' : appId;
  }

  /// Retorna a versão baseada no ambiente
  static String _getVersionForEnvironment(Environment env) {
    const version = String.fromEnvironment('APP_VERSION', defaultValue: '1.0.0');
    return '$version-${env.name}';
  }

  /// Propriedades de conveniência
  Environment get environment => appConfig.env;
  bool get enableLogs => true;
  bool get enableCrashReporting => true;
  bool get enableRum => environmentConfig.enableRum;
  bool get enableTracing => environmentConfig.enableTracing;
  double get rumSampleRate => environmentConfig.sampleRateRum;
  double get tracingSampleRate => environmentConfig.sampleRateTracing;
  bool get shouldLogDetailed => environmentConfig.enableDetailedLogs;
}
