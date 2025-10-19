import 'package:flutter/foundation.dart';

import 'logger_config.dart';

/// Environment configuration for logger settings
/// Handles environment-based configuration based on build mode and environment variables
class EnvironmentConfig {
  /// Creates logger configuration based on current environment
  static LoggerConfig createLoggerConfig() {
    // In debug mode, enable all logging
    if (kDebugMode) {
      return LoggerConfig.development();
    }

    // In release mode, check environment variables or use production defaults
    return LoggerConfig.production();
  }

  /// Checks if logs should be suppressed based on environment
  static bool get suppressLogs {
    // In debug mode, never suppress logs
    if (kDebugMode) return false;

    // In release mode, check environment variable
    // This would typically come from your environment configuration
    // For now, we'll use a default value
    return false;
  }

  /// Checks if debug logs should be enabled
  static bool get enableDebugLogs {
    // Only enable debug logs in debug mode
    return kDebugMode;
  }

  /// Checks if console logs should be enabled
  static bool get enableConsoleLogs {
    // Only enable console logs in debug mode
    return kDebugMode;
  }

  /// Checks if Datadog logs should be enabled
  static bool get enableDatadogLogs {
    // Enable Datadog logs in both debug and release modes
    // This should be controlled by your environment configuration
    return true;
  }

  /// Gets the current environment name
  static String get environment {
    if (kDebugMode) {
      return 'development';
    }

    return 'production';
  }

  /// Checks if the app is running in test mode
  static bool get isTestMode {
    return kDebugMode && const bool.fromEnvironment('dart.vm.product') == false;
  }
}
