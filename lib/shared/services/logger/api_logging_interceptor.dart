import 'package:dio/dio.dart';

import '../../../support/utils/session_manager.dart';
import 'logger.dart';

class ApiLoggingInterceptor extends Interceptor {
  final SessionManagerProtocol _sessionManager;

  ApiLoggingInterceptor({
    required SessionManagerProtocol sessionManager,
  }) : _sessionManager = sessionManager;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final userId = _sessionManager.user?.userId;
    final startTime = DateTime.now();

    // Store start time for duration calculation
    options.extra['start_time'] = startTime;

    LoggerService.logApiRequest(
      endpoint: '${options.baseUrl}${options.path}',
      method: options.method,
      headers: _sanitizeHeaders(options.headers),
      body: options.data,
      queryParameters: options.queryParameters,
      userId: userId,
    );

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final userId = _sessionManager.user?.userId;
    final duration = _calculateRequestDuration(response.requestOptions);

    LoggerService.logApiResponse(
      endpoint:
          '${response.requestOptions.baseUrl}${response.requestOptions.path}',
      method: response.requestOptions.method,
      statusCode: response.statusCode ?? 0,
      responseData: response.data,
      body: response.requestOptions.data,
      queryParameters: response.requestOptions.queryParameters,
      userId: userId,
      duration: duration,
    );

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final userId = _sessionManager.user?.userId;
    final duration = _calculateRequestDuration(err.requestOptions);
    final endpoint = '${err.requestOptions.baseUrl}${err.requestOptions.path}';
    final method = err.requestOptions.method;
    final statusCode = err.response?.statusCode ?? 0;

    // Use specialized network error logging for status code 0 (network issues)
    if (statusCode == 0) {
      LoggerService.logNetworkError(
        endpoint: endpoint,
        method: method,
        error: err,
        userId: userId,
        duration: duration,
      );
    } else {
      // Use regular API error logging for HTTP errors
      LoggerService.logApiError(
        endpoint: endpoint,
        method: method,
        statusCode: statusCode,
        responseData: err.response?.data,
        error: err,
        userId: userId,
        duration: duration,
        errorType: err.type.toString(),
        errorMessage: err.message,
      );
    }

    handler.next(err);
  }

  Map<String, dynamic> _sanitizeHeaders(Map<String, dynamic> headers) {
    final sanitized = Map<String, dynamic>.from(headers);

    // Remove or mask sensitive headers
    const sensitiveKeys = [
      'authorization',
      'Authorization',
      'x-api-key',
      'X-API-Key',
      'cookie',
      'Cookie',
      'token',
      'Token',
      'access_token',
      'Access-Token',
      'accessToken',
      'Access-Token',
      'refresh_token',
      'Refresh-Token',
      'refreshToken',
      'Refresh-Token',
    ];

    for (final key in sensitiveKeys) {
      if (sanitized.containsKey(key)) {
        sanitized[key] = '[REDACTED]';
      }
    }

    return sanitized;
  }

  Duration? _calculateRequestDuration(RequestOptions options) {
    final startTime = options.extra['start_time'] as DateTime?;
    if (startTime != null) {
      return DateTime.now().difference(startTime);
    }
    return null;
  }
}
