import 'package:flutter/foundation.dart';

import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import 'logger_config.dart';

class EnvironmentConfig {
  static LoggerConfig createLoggerConfig() {
    try {
      final remoteConfig = RemoteConfigProvider.instance;

      final logThresholdString = remoteConfig.getString(
        RemoteConfigValues.logThreshold.valueKey,
      );

      final logThreshold = LoggerConfig.parseLogLevel(logThresholdString);

      final errorTrackingPercentage = remoteConfig.getInt(
        RemoteConfigValues.errorTrackingPercentage.valueKey,
      );

      if (kDebugMode) {
        return LoggerConfig.development().copyWith(
          logThreshold: logThreshold,
          errorTrackingPercentage: errorTrackingPercentage.toDouble(),
        );
      }

      return LoggerConfig.production().copyWith(
        logThreshold: logThreshold,
        errorTrackingPercentage: errorTrackingPercentage.toDouble(),
      );
    } on Exception catch (e) {
      // Fallback to default configuration if Remote Config is not available
      debugPrint('Using fallback logger config due to Remote Config error: $e');

      if (kDebugMode) {
        return LoggerConfig.development();
      }

      return LoggerConfig.production();
    }
  }

  static bool get suppressLogs {
    if (kDebugMode) return false;

    return false;
  }

  static bool get enableDebugLogs {
    return kDebugMode;
  }

  static bool get enableConsoleLogs {
    return kDebugMode;
  }

  static bool get enableDatadogLogs {
    return true;
  }

  static String get environment {
    if (kDebugMode) {
      return 'development';
    }

    return 'production';
  }

  static bool get isTestMode {
    return kDebugMode && const bool.fromEnvironment('dart.vm.product') == false;
  }
}
