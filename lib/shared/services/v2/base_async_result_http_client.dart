import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../support/extensions/async_result_exception.dart';
import 'async_result_client.dart';

base class BaseAsyncResultDioClient implements AsyncResultClient {
  final Dio _dio;

  BaseAsyncResultDioClient(BaseOptions options) : _dio = Dio(options) {
    _dio.options = options;

    _dio.interceptors.add(LogInterceptor(
      request: false,
      requestHeader: false,
      responseHeader: false,
    ));
  }

  @override
  AsyncResult<R> get<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
  }) async {
    try {
      final response =
          await _dio.get(resource, options: Options(headers: headers));
      return Success(response.data as R);
    } on DioException catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<R> post<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await _dio.post(resource,
          data: body, options: Options(headers: headers));
      return Success(response.data as R);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data['error']?['message'] ?? 'Ocorreu um erro inesperado';
      return Failure(AsyncResultException(errorMessage));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<R> put<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
  }) async {
    try {
      final response = await _dio.put(resource,
          data: body, options: Options(headers: headers));
      return Success(response.data as R);
    } on DioException catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<R> delete<R extends Map<String, dynamic>>(
    String resource, {
    Map<String, String>? headers,
  }) async {
    try {
      final response =
          await _dio.delete(resource, options: Options(headers: headers));
      return Success(response.data as R);
    } on DioException catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }
}
