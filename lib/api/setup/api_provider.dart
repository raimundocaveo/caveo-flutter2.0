import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../features/auth/services/auth_storage.dart';
import '../../features/auth/services/auth_storage_impl.dart';
import '../../shared/services/storage_service.dart';
import '../../shared/services/v2/base_async_result_http_client.dart';
import '../../support/utils/session_manager.dart';
import '../interceptors/token_interceptor.dart';
import 'api_host.dart';
import 'endpoint.dart';

typedef Failure = void Function(DioException error);
typedef Success = void Function(dynamic result);

class ApiProvider {
  late final Dio _dio;

  ApiProvider({Dio? dio}) {
    final baseOptions = BaseOptions(baseUrl: ApiHost.baseURL);

    _dio = dio ?? Dio(baseOptions);

    TokenExpiredDioException(
      _dio,
      AuthStorageImpl(
        StorageService(SessionManager.instance.secureStorage),
        SessionManager.instance,
      ),
    );

    // _dio.interceptors
    //     .add(TokenExpiredInterceptor(sessionManager: SessionManager.instance));
  }

  Future<void> request({
    required Endpoint endpoint,
    ResponseType? responseType,
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    Map<String, dynamic>? headers,
  }) async {
    _dio.options.headers = {
      ...await ApiHost.sessionHeaders,
      if (headers != null) ...headers,
    };
    _dio.options.method = endpoint.method.name;
    _dio.options.queryParameters = endpoint.queryParameters ?? {};
    _dio.options.baseUrl = ApiHost.baseURL;
    _dio.options.contentType = endpoint.contentType ?? ContentType.json.value;
    _dio.options.responseType = responseType ?? ResponseType.json;

    try {
      final response = await _dio.request(endpoint.path, data: endpoint.data);
      success?.call(response.data);
    } on DioException catch (error) {
      failure?.call(error);
    } finally {
      onComplete?.call();
    }
  }

  Future<void> get({
    required String url,
    Success? success,
    Failure? failure,
  }) async {
    _dio.options.responseType = ResponseType.bytes;
    _dio.options.followRedirects = false;

    try {
      final response = await _dio.get(url);
      success?.call(response.data);
    } on DioException catch (error) {
      failure?.call(error);
    }
  }

  Future<dynamic> requestAsync({
    required Endpoint endpoint,
  }) async {
    _dio.options.method = endpoint.method.name;
    _dio.options.headers = await ApiHost.sessionHeaders;
    _dio.options.queryParameters = endpoint.queryParameters ?? {};
    _dio.options.baseUrl = ApiHost.baseURL;
    _dio.options.contentType = endpoint.contentType ?? ContentType.json.value;
    _dio.options.responseType = ResponseType.json;

    try {
      final response = await _dio.request(endpoint.path, data: endpoint.data);
      return response.data;
    } on DioException {
      rethrow;
    }
  }
}
