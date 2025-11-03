import 'dart:convert';
import 'package:dio/dio.dart';

import '../../../support/utils/session_manager.dart';
import 'logger.dart';

class ApiLoggingInterceptor extends Interceptor {
  final SessionManagerProtocol _sessionManager;

  ApiLoggingInterceptor({required SessionManagerProtocol sessionManager})
    : _sessionManager = sessionManager;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final userId = _sessionManager.user?.userId;
    final startTime = DateTime.now();

    options.extra['start_time'] = startTime;

    final endpoint = options.uri.toString().isNotEmpty
        ? options.uri.toString()
        : '${options.baseUrl}${options.path}';

    final isCaveoDomain = _isCaveoDomain(endpoint);

    LoggerService.logApiRequest(
      endpoint: endpoint,
      method: options.method,
      headers: isCaveoDomain ? _sanitizeHeaders(options.headers) : null,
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

    dynamic responseData = response.data;

    if (responseData is String && responseData.isNotEmpty) {
      try {
        responseData = jsonDecode(responseData);
      } on Exception catch (_) {}
    }

    LoggerService.logApiResponse(
      endpoint:
          '${response.requestOptions.baseUrl}${response.requestOptions.path}',
      method: response.requestOptions.method,
      statusCode: response.statusCode ?? 0,
      responseData: responseData,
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

    dynamic responseData;
    final data = err.response?.data;

    if (data is Map) {
      responseData =
          data['message'] ?? data['error']?['message'] ?? data['error'] ?? data;
    } else {
      responseData = data;
    }

    if (statusCode == 0) {
      LoggerService.logNetworkError(
        endpoint: endpoint,
        method: method,
        error: err,
        userId: userId,
        duration: duration,
      );
    } else {
      LoggerService.logApiError(
        endpoint: endpoint,
        method: method,
        statusCode: statusCode,
        responseData: responseData,
        error: err,
        userId: userId,
        duration: duration,
        errorMessage: err.message,
      );
    }

    handler.next(err);
  }

  Map<String, dynamic> _sanitizeHeaders(Map<String, dynamic> headers) {
    final sanitized = Map<String, dynamic>.from(headers);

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

  bool _isCaveoDomain(String url) {
    try {
      final uri = Uri.parse(url);
      final host = uri.host.toLowerCase();
      return host.endsWith('.caveo.com.br') || host == 'caveo.com.br';
    } on Exception catch (_) {
      return false;
    }
  }
}
