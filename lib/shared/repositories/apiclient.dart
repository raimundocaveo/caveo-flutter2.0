import 'package:caveo/shared/repositories/apiclient_interceptor.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:dio/dio.dart';
import 'package:caveo/.env.dart' as env;
import 'package:dio_retry/dio_retry.dart';

class ApiClient {
  String baseUrl;
  String apiKey;
  BaseOptions options;
  Dio httpClient;

  ApiClient({httpClient, baseUrl}) {
    this.apiKey = "apikey";
    this.baseUrl = baseUrl ?? env.API_URL;
    options = BaseOptions(
      baseUrl: this.baseUrl,
      connectTimeout: 8000,
      receiveTimeout: 3000,
      headers: {
        "Content-Type": "application/json",
      },
    );
    this.httpClient = httpClient ?? Dio(options);
    this.httpClient.interceptors.add(ApiClientInterceptor.interceptor());
    this.httpClient.interceptors.add(RetryInterceptor(dio: this.httpClient));
  }

  Future<dynamic> getAll(Request request, {String filter}) async {
    String queryFilter = filter ?? '';

    try {
      this.httpClient.options.baseUrl =
          this.httpClient.options.baseUrl ?? env.API_URL;
      final response = await this.httpClient.get(
          "${request.resource}$queryFilter",
          options: Options(headers: request.headers));
      return response.data;
    } catch (err) {
      throw err;
    }
  }

  Future<dynamic> getById(Request request, String id) async {
    final response = await this.httpClient.get("/${request.resource}/$id",
        options: Options(headers: request.headers));
    return response;
  }

  Future<Response> getSimple(Request request) async {
    final Response response = await this.httpClient.get('/${request.resource}',
        options: Options(headers: request.headers));
    return response;
  }

  Future<Response> putSimple(Request request) async {
    final Response response = await this.httpClient.put('/${request.resource}',
        options: Options(headers: request.headers), data: request.body);
    return response;
  }

  Future<Response> deleteSimple(Request request) async {
    final Response response = await this.httpClient.delete(
        '/${request.resource}',
        options: Options(headers: request.headers),
        data: request.body);
    return response;
  }

  Future<dynamic> put(Request request, String id) async {
    final response = await this.httpClient.put("/${request.resource}/$id",
        options: Options(headers: request.headers), data: request.body);
    return response;
  }

  Future<dynamic> patch(Request request, String id) async {
    final response = await this.httpClient.patch("/${request.resource}/$id",
        options: Options(headers: request.headers), data: request.body);
    return response;
  }

  Future<dynamic> post(Request request) async {
    final response = await this.httpClient.post("/${request.resource}",
        options: Options(headers: request.headers), data: request.body);
    return response;
  }

  Future<dynamic> delete(Request request, String id) async {
    final response = await this.httpClient.delete("/${request.resource}/$id",
        options: Options(headers: request.headers));
    return response;
  }
}
