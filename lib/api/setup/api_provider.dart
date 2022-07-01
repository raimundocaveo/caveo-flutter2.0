import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'api_host.dart';
import 'endpoint.dart';

typedef Failure = void Function(DioError error);
typedef Success = void Function(dynamic result);

class ApiProvider {
  final Dio _dio = Dio();

  Future<void> request({@required Endpoint endpoint, Success success, Failure failure}) async {
    _dio.options.method = endpoint.method.name;
    _dio.options.headers = await ApiHost.sessionHeaders;
    _dio.options.queryParameters = endpoint.queryParameters ?? {};
    _dio.options.baseUrl = '${ApiHost.baseURL}${ApiHost.versionPath}';
    _dio.options.contentType = endpoint.contentType ?? ContentType.json.value;

    try {
      final response = await _dio.request(endpoint.path, data: endpoint.data);
      success?.call(response.data);
    } on DioError catch (e) {
      failure?.call(e);
    }
  }
}
