import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart' as datadog;
import 'package:dio/dio.dart';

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
      resource: 'ApiRequest',
      userId: userId,
      request: {
        'endpoint': endpoint,
        'method': method,
        'timestamp': DateTime.now().toIso8601String(),
        if (headers != null) 'headers': headers,
        if (body != null) 'body': body,
        if (queryParameters != null) 'query_parameters': queryParameters,
      },
    );

    info('Requisição da API: $method $endpoint', metadata: metadata);
  }

  static void logApiResponse({
    required String endpoint,
    required String method,
    required int statusCode,
    Map<String, dynamic>? responseData,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    String? userId,
    Duration? duration,
  }) {
    final metadata = LoggerMetadata(
      resource: 'ApiResponse',
      userId: userId,
      response: {
        'status_code': statusCode,
        'timestamp': DateTime.now().toIso8601String(),
        if (duration != null) 'duration_ms': duration.inMilliseconds,
        if (responseData != null) 'data': responseData,
        if (body != null) 'body': body,
        if (queryParameters != null) 'query_parameters': queryParameters,
      },
    );

    final level = statusCode >= 400 ? 'error' : 'info';
    final durationText =
        duration != null ? ' (${duration.inMilliseconds}ms)' : '';

    if (level == 'error') {
      error(
        'Erro na resposta da requisição da API: $method $endpoint - Status: $statusCode$durationText',
        metadata: metadata,
      );
    } else {
      info(
        'Resposta da requisição da API: $method $endpoint - Status: $statusCode$durationText',
        metadata: metadata,
      );
    }
  }

  static void logApiError({
    required String endpoint,
    required String method,
    required int statusCode,
    Map<String, dynamic>? responseData,
    required Object error,
    String? userId,
    Duration? duration,
    String? errorType,
    String? errorMessage,
  }) {
    final metadata = LoggerMetadata(
      resource: 'ApiError',
      userId: userId,
      response: {
        'status_code': statusCode,
        'timestamp': DateTime.now().toIso8601String(),
        if (duration != null) 'duration_ms': duration.inMilliseconds,
        if (responseData != null) 'data': responseData,
        if (errorType != null) 'error_type': errorType,
        if (errorMessage != null) 'error_message': errorMessage,
      },
    );

    final durationText =
        duration != null ? ' (${duration.inMilliseconds}ms)' : '';
    final errorTypeText = errorType != null ? ' - $errorType' : '';
    final statusText =
        statusCode == 0 ? 'Network Error' : 'Status: $statusCode';

    logger.error(
      'Erro na API: $method $endpoint - $statusText$errorTypeText$durationText',
      error: error,
      metadata: metadata,
    );
  }

  static void logNetworkError({
    required String endpoint,
    required String method,
    required DioException error,
    String? userId,
    Duration? duration,
  }) {
    final errorType = error.type.toString();
    final errorMessage = error.message ?? 'Unknown network error';

    String networkErrorDescription;
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        networkErrorDescription = 'Connection Timeout';
        break;
      case DioExceptionType.sendTimeout:
        networkErrorDescription = 'Send Timeout';
        break;
      case DioExceptionType.receiveTimeout:
        networkErrorDescription = 'Receive Timeout';
        break;
      case DioExceptionType.badCertificate:
        networkErrorDescription = 'SSL Certificate Error';
        break;
      case DioExceptionType.connectionError:
        networkErrorDescription = 'Connection Error';
        break;
      case DioExceptionType.cancel:
        networkErrorDescription = 'Request Cancelled';
        break;
      case DioExceptionType.unknown:
        networkErrorDescription = 'Unknown Network Error';
        break;
      default:
        networkErrorDescription = 'Network Error';
    }

    final metadata = LoggerMetadata(
      resource: 'NetworkError',
      userId: userId,
      additionalData: {
        'endpoint': endpoint,
        'method': method,
        'error_type': errorType,
        'error_message': errorMessage,
        'network_error': networkErrorDescription,
        'timestamp': DateTime.now().toIso8601String(),
        if (duration != null) 'duration_ms': duration.inMilliseconds,
      },
    );

    final durationText =
        duration != null ? ' (${duration.inMilliseconds}ms)' : '';

    logger.error(
      'Erro de rede: $method $endpoint - $networkErrorDescription$durationText',
      error: error,
      metadata: metadata,
    );
  }

  static void logUserAction({
    required String action,
    String? screen,
    Map<String, dynamic>? additionalData,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'UserAction',
      userId: userId,
      additionalData: {
        'action': action,
        if (screen != null) 'screen': screen,
        ...?additionalData,
      },
    );

    info('Ação do usuário: $action', metadata: metadata);
  }

  static void logNavigation({
    required String from,
    required String to,
    String? userId,
  }) {
    final metadata = LoggerMetadata(
      resource: 'Navigation',
      userId: userId,
      additionalData: {
        'from': from,
        'to': to,
      },
    );

    info('Navegação: $from -> $to', metadata: metadata);
  }
}
