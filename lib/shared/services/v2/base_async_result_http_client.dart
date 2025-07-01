import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../../features/auth/services/auth_provider_cognito.dart';
import '../../../features/auth/services/auth_storage.dart';
import '../../../support/extensions/async_result_exception.dart';
import '../../../support/utils/mobile_router.dart';
import 'async_result_client.dart';

class TokenExpiredDioException {
  final Dio _dio;
  final AuthStorage authStorage;

  TokenExpiredDioException(this._dio, this.authStorage) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          if (error.response?.statusCode == 401) {
            handleUnauthorizedError();
          }
          return handler.next(error);
        },
      ),
    );
  }

  AsyncResult<Unit> handleUnauthorizedError() async {
    try {
      final storageResult = await authStorage.getTokens();

      if (storageResult.isError()) {
        MobileRouter.redirectToAuthentication();
        return const Success(unit);
      }

      final refreshToken = storageResult.getOrNull()?.refreshToken;

      if (refreshToken == null) {
        MobileRouter.redirectToAuthentication();
        return const Success(unit);
      }

      final requestResult = await AuthProviderCognito(dio: Dio())
          .refreshToken(refreshToken: refreshToken);

      final refreshData = requestResult.getOrNull();

      if (requestResult.isError() || refreshData == null) {
        MobileRouter.redirectToAuthentication();
        return const Success(unit);
      }

      final saveStorageResult = await authStorage.saveToken(
        refreshToken: refreshData.refreshToken,
        token: refreshData.accessToken,
      );

      if (saveStorageResult.isError()) {
        MobileRouter.redirectToAuthentication();
        return const Success(unit);
      }

      return const Success(unit);
    } on Exception {
      MobileRouter.redirectToAuthentication();
      return const Success(unit);
    }
  }
}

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

    TokenExpiredDioException(
      _dio,
      authStorage,
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final response = await authStorage.getTokens();
          if (response.isError()) {
            return handler.next(options);
          }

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
