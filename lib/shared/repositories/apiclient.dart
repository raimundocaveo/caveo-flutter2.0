import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../.env.dart' as env;
import '../../support/utils/session_manager.dart';
import '../services/logger/api_logging_interceptor.dart';
import '../services/logger/logger.dart';
import 'apiclient_interceptor.dart';
import 'request.dart';

class ApiClient {
  late String baseUrl;
  late String apiKey;
  late BaseOptions options;
  late Dio httpClient;

  static String get baseURL {
    if (kDebugMode) {
      return '${env.BASE_API_URL_STAGING}/api/v3';
    }

    return '${env.BASE_API_URL_PRODUCTION}/api/v3';
  }

  ApiClient({httpClient, baseUrl}) {
    apiKey = 'apikey';
    this.baseUrl = baseURL;
    options = BaseOptions(
      baseUrl: this.baseUrl,
      headers: {
        'Content-Type': 'application/json',
      },
    );
    this.httpClient = httpClient ?? Dio(options);

    this.httpClient.interceptors.add(ApiLoggingInterceptor(
          sessionManager: SessionManager.instance,
        ));

    this.httpClient.interceptors.add(ApiClientInterceptor.interceptor());
  }

  Future<dynamic> getAll(Request request, {String? filter}) async {
    final queryFilter = filter ?? '';

    try {
      httpClient.options.baseUrl = httpClient.options.baseUrl;

      final response = await httpClient.get(
        '${request.resource}$queryFilter',
        options: Options(headers: request.headers),
      );

      return response.data;
    } on Exception catch (err) {
      LoggerService.error(
        'Erro ao buscar dados da API',
        error: err,
        metadata: const LoggerMetadata(
          resource: 'ApiClient',
          additionalData: {'action': 'get_all'},
        ),
      );
    }
  }

  Future<dynamic> getById(Request request, String id) async {
    final response = await httpClient.get(
      '/${request.resource}/$id',
      options: Options(headers: request.headers),
    );

    return response;
  }

  Future<Response> getSimple(Request request) async {
    final response = await httpClient.get(
      '/${request.resource}',
      options: Options(headers: request.headers),
    );

    return response;
  }

  Future<Response> putSimple(Request request) async {
    final response = await httpClient.put(
      '/${request.resource}',
      options: Options(headers: request.headers),
      data: request.body,
    );

    return response;
  }

  Future<Response> deleteSimple(Request request) async {
    final response = await httpClient.delete(
      '/${request.resource}',
      options: Options(headers: request.headers),
      data: request.body,
    );

    return response;
  }

  Future<dynamic> put(Request request, String id) async {
    final response = await httpClient.put(
      '/${request.resource}/$id',
      options: Options(headers: request.headers),
      data: request.body,
    );

    return response;
  }

  Future<dynamic> patch(Request request, String id) async {
    final response = await httpClient.patch(
      '/${request.resource}/$id',
      options: Options(headers: request.headers),
      data: request.body,
    );

    return response;
  }

  Future<dynamic> post(Request request) async {
    final response = await httpClient.post(
      '/${request.resource}',
      options: Options(headers: request.headers),
      data: request.body,
    );

    return response;
  }

  Future<dynamic> postParams(Request request, String id) async {
    final response = await httpClient.post(
      '/${request.resource}/$id',
      options: Options(headers: request.headers),
      data: request.body,
    );

    return response;
  }

  Future<dynamic> delete(Request request, String id) async {
    final response = await httpClient.delete(
      '/${request.resource}/$id',
      options: Options(headers: request.headers),
    );

    return response;
  }
}
