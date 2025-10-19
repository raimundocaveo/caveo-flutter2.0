/// Configuration class for logger settings
/// Handles environment-based configuration and feature flags
class LoggerConfig {
  /// Whether to suppress all logging (useful for production builds)
  final bool suppressLogs;
  
  /// Whether to enable debug logging
  final bool enableDebugLogs;
  
  /// Whether to enable console logging in debug mode
  final bool enableConsoleLogs;
  
  /// Whether to enable Datadog logging
  final bool enableDatadogLogs;

  const LoggerConfig({
    this.suppressLogs = false,
    this.enableDebugLogs = true,
    this.enableConsoleLogs = true,
    this.enableDatadogLogs = true,
  });

  /// Creates a production configuration that suppresses debug logs
  factory LoggerConfig.production() {
    return const LoggerConfig(
      suppressLogs: false,
      enableDebugLogs: false,
      enableConsoleLogs: false,
      enableDatadogLogs: true,
    );
  }

  /// Creates a development configuration with all logging enabled
  factory LoggerConfig.development() {
    return const LoggerConfig(
      suppressLogs: false,
      enableDebugLogs: true,
      enableConsoleLogs: true,
      enableDatadogLogs: true,
    );
  }

  /// Creates a test configuration that suppresses all logs
  factory LoggerConfig.test() {
    return const LoggerConfig(
      suppressLogs: true,
      enableDebugLogs: false,
      enableConsoleLogs: false,
      enableDatadogLogs: false,
    );
  }

  /// Creates a copy of this configuration with updated values
  LoggerConfig copyWith({
    bool? suppressLogs,
    bool? enableDebugLogs,
    bool? enableConsoleLogs,
    bool? enableDatadogLogs,
  }) {
    return LoggerConfig(
      suppressLogs: suppressLogs ?? this.suppressLogs,
      enableDebugLogs: enableDebugLogs ?? this.enableDebugLogs,
      enableConsoleLogs: enableConsoleLogs ?? this.enableConsoleLogs,
      enableDatadogLogs: enableDatadogLogs ?? this.enableDatadogLogs,
    );
  }

  @override
  String toString() {
    return 'LoggerConfig(suppressLogs: $suppressLogs, enableDebugLogs: $enableDebugLogs, enableConsoleLogs: $enableConsoleLogs, enableDatadogLogs: $enableDatadogLogs)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoggerConfig &&
        other.suppressLogs == suppressLogs &&
        other.enableDebugLogs == enableDebugLogs &&
        other.enableConsoleLogs == enableConsoleLogs &&
        other.enableDatadogLogs == enableDatadogLogs;
  }

  @override
  int get hashCode {
    return suppressLogs.hashCode ^
        enableDebugLogs.hashCode ^
        enableConsoleLogs.hashCode ^
        enableDatadogLogs.hashCode;
  }
}
