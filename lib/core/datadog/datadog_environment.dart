import '../../config/environment.dart';

/// Extensão para facilitar o uso do enum Environment com DataDog
extension EnvironmentDatadogExtension on Environment {
  /// Verifica se o ambiente atual é produção
  bool get isProduction => this == Environment.production;
  
  /// Verifica se o ambiente é de desenvolvimento (local ou develop)
  bool get isDevelopment => this == Environment.local || this == Environment.develop;
  
  /// Verifica se o ambiente é de teste (sandbox ou staging)
  bool get isTesting => this == Environment.sandbox || this == Environment.staging;

  /// Retorna configurações específicas do DataDog para cada ambiente
  DatadogEnvironmentConfig get datadogConfig {
    switch (this) {
      case Environment.local:
        return DatadogEnvironmentConfig(
          sampleRateRum: 100.0,
          sampleRateTracing: 100.0,
          enableDetailedLogs: true,
          enableRum: true,
          enableTracing: true,
        );
      case Environment.develop:
        return DatadogEnvironmentConfig(
          sampleRateRum: 100.0,
          sampleRateTracing: 100.0,
          enableDetailedLogs: true,
          enableRum: true,
          enableTracing: true,
        );
      case Environment.sandbox:
        return DatadogEnvironmentConfig(
          sampleRateRum: 80.0,
          sampleRateTracing: 50.0,
          enableDetailedLogs: true,
          enableRum: true,
          enableTracing: true,
        );
      case Environment.staging:
        return DatadogEnvironmentConfig(
          sampleRateRum: 50.0,
          sampleRateTracing: 30.0,
          enableDetailedLogs: false,
          enableRum: true,
          enableTracing: true,
        );
      case Environment.production:
        return DatadogEnvironmentConfig(
          sampleRateRum: 20.0,
          sampleRateTracing: 10.0,
          enableDetailedLogs: false,
          enableRum: true,
          enableTracing: true,
        );
    }
  }
}

/// Configuração específica do DataDog para cada ambiente
class DatadogEnvironmentConfig {
  /// Taxa de amostragem do RUM (0-100%)
  final double sampleRateRum;
  /// Taxa de amostragem do tracing (0-100%)
  final double sampleRateTracing;
  /// Se deve habilitar logs detalhados
  final bool enableDetailedLogs;
  /// Se deve habilitar RUM
  final bool enableRum;
  /// Se deve habilitar tracing
  final bool enableTracing;

  const DatadogEnvironmentConfig({
    required this.sampleRateRum,
    required this.sampleRateTracing,
    required this.enableDetailedLogs,
    required this.enableRum,
    required this.enableTracing,
  });
}
