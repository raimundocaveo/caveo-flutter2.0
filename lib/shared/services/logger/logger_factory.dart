import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';

import '../../../core/domain/entities/logger.dart';
import 'console_logger_impl.dart';
import 'datadog_logger_impl.dart';
import 'logger_config.dart';

/// Factory class for creating logger instances
/// Handles the creation of appropriate logger implementations based on configuration
class LoggerFactory {
  /// Creates a logger instance based on the provided configuration
  /// 
  /// [config] - Logger configuration
  /// [datadogSdk] - Optional Datadog SDK instance (required for Datadog logging)
  static Logger createLogger({
    required LoggerConfig config,
    DatadogSdk? datadogSdk,
  }) {
    // If Datadog is available and enabled, use Datadog logger
    if (datadogSdk != null && config.enableDatadogLogs) {
      return DatadogLoggerImpl(
        config: config,
        datadogSdk: datadogSdk,
      );
    }
    
    // Fallback to console logger
    return ConsoleLoggerImpl(config: config);
  }

  /// Creates a logger for development environment
  static Logger createDevelopmentLogger({DatadogSdk? datadogSdk}) {
    return createLogger(
      config: LoggerConfig.development(),
      datadogSdk: datadogSdk,
    );
  }

  /// Creates a logger for production environment
  static Logger createProductionLogger({DatadogSdk? datadogSdk}) {
    return createLogger(
      config: LoggerConfig.production(),
      datadogSdk: datadogSdk,
    );
  }

  /// Creates a logger for testing environment
  static Logger createTestLogger() {
    return createLogger(
      config: LoggerConfig.test(),
    );
  }
}
