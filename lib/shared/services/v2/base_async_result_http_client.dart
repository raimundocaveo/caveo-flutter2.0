import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../../features/auth/services/auth_storage.dart';
import '../../../support/extensions/async_result_exception.dart';
import '../../../support/utils/mobile_router.dart';
import '../../../support/utils/session_manager.dart';
import 'async_result_client.dart';

base class BaseAsyncResultDioClient implements AsyncResultClient {
  final Dio _dio;
  final AuthStorage authStorage;

  BaseAsyncResultDioClient(BaseOptions options, this.authStorage)
      : _dio = Dio(options) {
    _dio.options = options;

    _dio.interceptors.add(LogInterceptor(
      request: false,
      requestHeader: false,
      responseHeader: false,
    ));

    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          debugPrint('Error: ${error.message}');
          if (error.response?.statusCode == 401) {
            MobileRouter.redirectToAuthentication();
          }
          return handler.next(error);
        },
        onRequest: (options, handler) async {
          final response = await authStorage.getUser();
          final token = response.getOrNull()?.token;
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
      return Failure(AsyncResultException(
          exception.message ?? 'Ocorreu um erro inesperado'));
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
      final response = await _dio.put(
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
