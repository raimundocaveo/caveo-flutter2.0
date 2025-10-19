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

    LoggerService.logApiResponse(
      endpoint:
          '${response.requestOptions.baseUrl}${response.requestOptions.path}',
      method: response.requestOptions.method,
      statusCode: response.statusCode ?? 0,
      responseData: response.data,
      body: response.requestOptions.data,
      queryParameters: response.requestOptions.queryParameters,
      userId: userId,
    );

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final userId = _sessionManager.user?.userId;

    LoggerService.logApiResponse(
      endpoint: '${err.requestOptions.baseUrl}${err.requestOptions.path}',
      method: err.requestOptions.method,
      statusCode: err.response?.statusCode ?? 0,
      responseData: err.response?.data,
      userId: userId,
    );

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
}
