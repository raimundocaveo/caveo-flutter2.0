import 'datadog_config.dart';

class DatadogManager {
  static final DatadogManager instance = DatadogManager._internal();
  late DatadogConfig _config;
  bool _initialized = false;

  DatadogManager._internal();

  Future<void> initialize(DatadogConfig config) async {
    if (_initialized) return;
    _config = config;
    // Inicialize o SDK do Datadog aqui
    // Exemplo: DatadogSdk.initialize(config.clientToken, ...)
    _initialized = true;
  }

  DatadogConfig get config => _config;

  // Métodos utilitários para log, RUM, tracing, etc.
  void logInfo(String message, {Map<String, Object?>? attributes}) {
    // Envie log para o Datadog
  }

  void logDebug(String message, {Map<String, Object?>? attributes}) {
    // Envie log para o Datadog
  }

  void startView(String viewName, {Map<String, Object?>? attributes}) {
    // Inicie monitoramento de view
  }

  void stopView(String viewName, {Map<String, Object?>? attributes}) {
    // Pare monitoramento de view
  }
}
