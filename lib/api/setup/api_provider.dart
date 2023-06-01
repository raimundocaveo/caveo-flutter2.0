import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'api_host.dart';
import 'endpoint.dart';

typedef Failure = void Function(DioError error);
typedef Success = void Function(dynamic result);

class ApiProvider {
  late final Dio _dio;

  ApiProvider({Dio? dio}) {
    final baseOptions = BaseOptions(baseUrl: ApiHost.baseURL);

    _dio = dio ?? Dio(baseOptions);

    if (kDebugMode) {
      _dio.interceptors.add(PrettyDioLogger());
    }
  }

  Future<void> request({
    required Endpoint endpoint,
    ResponseType? responseType,
    Success? success,
    Failure? failure,
  }) async {
    _dio.options.method = endpoint.method.name;
    _dio.options.headers = await ApiHost.sessionHeaders;
    _dio.options.queryParameters = endpoint.queryParameters ?? {};
    _dio.options.baseUrl = '${ApiHost.baseURL}/${ApiHost.versionPath}';
    _dio.options.contentType = endpoint.contentType ?? ContentType.json.value;
    _dio.options.responseType = responseType ?? ResponseType.json;

    try {
      final response = await _dio.request(endpoint.path, data: endpoint.data);
      success?.call(response.data);
    } on DioError catch (error) {
      failure?.call(error);
    }
  }

  Future<void> requestV3({
    required Endpoint endpoint,
    ResponseType? responseType,
    Success? success,
    Failure? failure,
  }) async {
    _dio.options.method = endpoint.method.name;
    _dio.options.headers = await ApiHost.sessionHeaders;
    _dio.options.queryParameters = endpoint.queryParameters ?? {};
    _dio.options.baseUrl = '${ApiHost.baseURL}/v3';
    _dio.options.contentType = endpoint.contentType ?? ContentType.json.value;
    _dio.options.responseType = responseType ?? ResponseType.json;

    try {
      final response = await _dio.request(endpoint.path, data: endpoint.data);
      success?.call(response.data);
    } on DioError catch (error) {
      failure?.call(error);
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
    } on DioError catch (error) {
      failure?.call(error);
    }
  }
}
