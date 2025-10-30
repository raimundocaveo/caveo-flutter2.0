import 'logger_metadata.dart';

/// Abstract logger interface following Clean Architecture principles
/// This interface defines the contract for logging operations
/// Implementations should handle different logging levels and external services
abstract class Logger {
  /// Logs an informational message
  /// 
  /// [message] - The message to log
  /// [metadata] - Optional structured metadata
  void info(String message, {LoggerMetadata? metadata});

  /// Logs an error message
  /// 
  /// [message] - The error message to log
  /// [error] - Optional error object or exception
  /// [metadata] - Optional structured metadata
  void error(String message, {Object? error, LoggerMetadata? metadata});

  /// Logs a warning message
  /// 
  /// [message] - The warning message to log
  /// [error] - Optional error object or exception
  /// [metadata] - Optional structured metadata
  void warn(String message, {Object? error, LoggerMetadata? metadata});

  /// Logs a debug message
  /// 
  /// [message] - The debug message to log
  /// [metadata] - Optional structured metadata
  void debug(String message, {LoggerMetadata? metadata});
}
