import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart' as datadog;

import '../../../core/domain/entities/logger.dart';
import '../../../core/domain/entities/logger_metadata.dart';
import 'logger_config.dart';
import 'logger_factory.dart';

class LoggerService {
  static LoggerService? _instance;
  static Logger? _logger;

  LoggerService._();

  static LoggerService get instance {
    _instance ??= LoggerService._();
    return _instance!;
  }

  static void initialize({
    required LoggerConfig config,
    datadog.DatadogSdk? datadogSdk,
  }) {
    _logger = LoggerFactory.createLogger(
      config: config,
      datadogSdk: datadogSdk,
    );
  }

  static Logger get logger {
    if (_logger == null) {
      throw Exception(
        'Logger not initialized. Call LoggerService.initialize() first.',
      );
    }

    return _logger!;
  }

  static void info(String message, {LoggerMetadata? metadata}) {
    logger.info(message, metadata: metadata);
  }

  static void error(String message, {Object? error, LoggerMetadata? metadata}) {
    logger.error(message, error: error, metadata: metadata);
  }

  static void warn(String message, {Object? error, LoggerMetadata? metadata}) {
    logger.warn(message, error: error, metadata: metadata);
  }

  static void debug(String message, {LoggerMetadata? metadata}) {
    logger.debug(message, metadata: metadata);
  }

  static void logApiRequest({
    required String endpoint,
    required String method,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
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
        if (queryParameters != null) 'query_parameters': queryParameters,
      },
    );

    info('API Request: $method $endpoint', metadata: metadata);
  }

  static void logApiResponse({
    required String endpoint,
    required String method,
    required int statusCode,
    Map<String, dynamic>? responseData,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'API_RESPONSE',
      userId: userId,
      response: {
        if (responseData != null) 'data': responseData,
        if (body != null) 'body': body,
        if (queryParameters != null) 'query_parameters': queryParameters,
      },
    );

    final level = statusCode >= 400 ? 'error' : 'info';

    if (level == 'error') {
      error(
        'API Response: $method $endpoint - Status: $statusCode',
        metadata: metadata,
      );
    } else {
      info(
        'API Response: $method $endpoint - Status: $statusCode',
        metadata: metadata,
      );
    }
  }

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
}
