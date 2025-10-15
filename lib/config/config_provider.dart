import 'environment.dart';

/// Provider singleton para acessar configuração do app de qualquer lugar.
/// Inicialize no início do app com ConfigProvider.init().
class ConfigProvider {
  /// Instância única da configuração
  static late final AppConfig _instance;

  /// Getter para acessar configuração
  static AppConfig get instance => _instance;

  /// Inicializa a configuração a partir do dart-define
  static void init() {
    _instance = AppConfig.fromDartDefine();
  }
}
