// ignore_for_file: avoid_redundant_argument_values

enum LogLevel {
  debug(0),
  info(1),
  warning(2),
  error(3);

  const LogLevel(this.value);
  final int value;
}

class LoggerConfig {
  final bool suppressLogs;

  final bool enableDebugLogs;

  final bool enableConsoleLogs;

  final bool enableDatadogLogs;

  final LogLevel logThreshold;

  final double errorTrackingPercentage;

  const LoggerConfig({
    this.suppressLogs = false,
    this.enableDebugLogs = true,
    this.enableConsoleLogs = true,
    this.enableDatadogLogs = true,
    this.logThreshold = LogLevel.info,
    this.errorTrackingPercentage = 100.0,
  });

  factory LoggerConfig.production() {
    return const LoggerConfig(
      suppressLogs: false,
      enableDebugLogs: false,
      enableConsoleLogs: false,
      enableDatadogLogs: true,
      logThreshold: LogLevel.info,
      errorTrackingPercentage: 100.0,
    );
  }

  factory LoggerConfig.development() {
    return const LoggerConfig(
      suppressLogs: false,
      enableDebugLogs: true,
      enableConsoleLogs: true,
      enableDatadogLogs: true,
      logThreshold: LogLevel.debug,
      errorTrackingPercentage: 100.0,
    );
  }

  factory LoggerConfig.test() {
    return const LoggerConfig(
      suppressLogs: true,
      enableDebugLogs: false,
      enableConsoleLogs: false,
      enableDatadogLogs: false,
      logThreshold: LogLevel.error,
      errorTrackingPercentage: 0.0,
    );
  }

  LoggerConfig copyWith({
    bool? suppressLogs,
    bool? enableDebugLogs,
    bool? enableConsoleLogs,
    bool? enableDatadogLogs,
    LogLevel? logThreshold,
    double? errorTrackingPercentage,
  }) {
    return LoggerConfig(
      suppressLogs: suppressLogs ?? this.suppressLogs,
      enableDebugLogs: enableDebugLogs ?? this.enableDebugLogs,
      enableConsoleLogs: enableConsoleLogs ?? this.enableConsoleLogs,
      enableDatadogLogs: enableDatadogLogs ?? this.enableDatadogLogs,
      logThreshold: logThreshold ?? this.logThreshold,
      errorTrackingPercentage:
          errorTrackingPercentage ?? this.errorTrackingPercentage,
    );
  }

  @override
  String toString() {
    return 'LoggerConfig(suppressLogs: $suppressLogs, enableDebugLogs: $enableDebugLogs, enableConsoleLogs: $enableConsoleLogs, enableDatadogLogs: $enableDatadogLogs, logThreshold: $logThreshold, errorTrackingPercentage: $errorTrackingPercentage)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoggerConfig &&
        other.suppressLogs == suppressLogs &&
        other.enableDebugLogs == enableDebugLogs &&
        other.enableConsoleLogs == enableConsoleLogs &&
        other.enableDatadogLogs == enableDatadogLogs &&
        other.logThreshold == logThreshold &&
        other.errorTrackingPercentage == errorTrackingPercentage;
  }

  @override
  int get hashCode {
    return suppressLogs.hashCode ^
        enableDebugLogs.hashCode ^
        enableConsoleLogs.hashCode ^
        enableDatadogLogs.hashCode ^
        logThreshold.hashCode ^
        errorTrackingPercentage.hashCode;
  }

  static LogLevel parseLogLevel(String level) {
    switch (level.toLowerCase()) {
      case 'debug':
        return LogLevel.debug;
      case 'info':
        return LogLevel.info;
      case 'warning':
      case 'warn':
        return LogLevel.warning;
      case 'error':
        return LogLevel.error;
      default:
        return LogLevel.info;
    }
  }

  bool shouldLog(LogLevel level) {
    return level.value >= logThreshold.value;
  }
}
