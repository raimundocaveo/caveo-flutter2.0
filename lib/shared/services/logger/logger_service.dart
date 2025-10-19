import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';

import '../../../core/domain/entities/logger.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import '../session_replay/session_replay.dart';
import 'logger_config.dart';
import 'logger_factory.dart';

/// Service class for managing logger instances
/// Provides a singleton logger instance and utility methods
class LoggerService {
  static LoggerService? _instance;
  static Logger? _logger;

  LoggerService._();

  /// Gets the singleton instance of LoggerService
  static LoggerService get instance {
    _instance ??= LoggerService._();
    return _instance!;
  }

  /// Initializes the logger with the provided configuration
  /// Should be called during app initialization
  static void initialize({
    required LoggerConfig config,
    DatadogSdk? datadogSdk,
  }) {
    _logger = LoggerFactory.createLogger(
      config: config,
      datadogSdk: datadogSdk,
    );
  }

  /// Gets the current logger instance
  /// Throws an exception if logger is not initialized
  static Logger get logger {
    if (_logger == null) {
      throw Exception(
          'Logger not initialized. Call LoggerService.initialize() first.');
    }
    return _logger!;
  }

  /// Convenience method for info logging
  static void info(String message, {LoggerMetadata? metadata}) {
    logger.info(message, metadata: metadata);
  }

  /// Convenience method for error logging
  static void error(String message, {Object? error, LoggerMetadata? metadata}) {
    logger.error(message, error: error, metadata: metadata);

    // Trigger session replay for errors
    _triggerSessionReplayForError(message, error, metadata);
  }

  /// Convenience method for warning logging
  static void warn(String message, {Object? error, LoggerMetadata? metadata}) {
    logger.warn(message, error: error, metadata: metadata);
  }

  /// Convenience method for debug logging
  static void debug(String message, {LoggerMetadata? metadata}) {
    logger.debug(message, metadata: metadata);
  }

  /// Logs API request information
  static void logApiRequest({
    required String endpoint,
    required String method,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? body,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'API_REQUEST',
      userId: userId,
      request: {
        'endpoint': endpoint,
        'method': method,
        if (headers != null) 'headers': headers,
        if (body != null) 'body': body,
      },
    );

    info('API Request: $method $endpoint', metadata: metadata);
  }

  /// Logs API response information
  static void logApiResponse({
    required String endpoint,
    required String method,
    required int statusCode,
    Map<String, dynamic>? responseData,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'API_RESPONSE',
      userId: userId,
      response: {
        'endpoint': endpoint,
        'method': method,
        'statusCode': statusCode,
        if (responseData != null) 'data': responseData,
      },
    );

    final level = statusCode >= 400 ? 'error' : 'info';
    if (level == 'error') {
      error('API Response: $method $endpoint - Status: $statusCode',
          metadata: metadata);
    } else {
      info('API Response: $method $endpoint - Status: $statusCode',
          metadata: metadata);
    }
  }

  /// Logs user action information
  static void logUserAction({
    required String action,
    String? screen,
    Map<String, dynamic>? additionalData,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'USER_ACTION',
      userId: userId,
      additionalData: {
        'action': action,
        if (screen != null) 'screen': screen,
        ...?additionalData,
      },
    );

    info('User Action: $action', metadata: metadata);
  }

  /// Logs navigation events
  static void logNavigation({
    required String from,
    required String to,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'NAVIGATION',
      userId: userId,
      additionalData: {
        'from': from,
        'to': to,
      },
    );

    info('Navigation: $from -> $to', metadata: metadata);
  }

  /// Trigger session replay for error logging
  static void _triggerSessionReplayForError(
    String message,
    Object? error,
    LoggerMetadata? metadata,
  ) {
    try {
      // Extract error type from metadata or message
      String errorType = 'unknown';
      if (metadata?.additionalData != null) {
        errorType = metadata!.additionalData!['action'] ?? 'unknown';
      } else if (message.toLowerCase().contains('erro')) {
        errorType = 'general_error';
      }

      // Extract screen information
      String? screen;
      if (metadata?.additionalData != null) {
        screen = metadata!.additionalData!['screen'] as String?;
      }

      // Extract request information (this is the actual request data)
      Map<String, dynamic>? request = metadata?.request;

      // Trigger session replay
      SessionReplayService.instance.handleError(
        errorType: errorType,
        errorMessage: message,
        error: error ?? message,
        userId: metadata?.userId,
        screen: screen,
        request: request,
        additionalData: metadata?.toMap(),
      );
    } catch (e) {
      // Don't let session replay errors break the logging
      print('Error triggering session replay: $e');
    }
  }
}
