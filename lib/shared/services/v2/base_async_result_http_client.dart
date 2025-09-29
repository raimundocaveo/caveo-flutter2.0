import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../support/extensions/async_result_exception.dart';
import '../../../support/utils/session_manager.dart';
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

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = SessionManager.instance.user?.token;
          if (token == null) return handler.next(options);

          options.headers['Authorization'] = 'Bearer $token';
          return handler.next(options);
        },
      ),
    );
  }

  @override
  AsyncResult<Response> get(
    String resource, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        resource,
        queryParameters: queryParameters,
        options: Options(
          headers: headers,
        ),
      );

      return Success(response);
    } on DioException catch (exception) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<Response> post(
    String resource, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    try {
      final response = await _dio.post(
        resource,
        data: body,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data['error']?['message'] ?? 'Ocorreu um erro inesperado';
      return Failure(AsyncResultException(errorMessage));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<Response> put(
    String resource, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    try {
      final response = await _dio.patch(
        resource,
        data: body,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<Response> patch(
    String resource, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    try {
      final response = await _dio.patch(
        resource,
        data: body,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<Response> delete(
    String resource, {
    Map<String, String>? headers,
  }) async {
    try {
      final response = await _dio.delete(
        resource,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }
}
