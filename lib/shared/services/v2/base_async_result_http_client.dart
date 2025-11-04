import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../core/domain/entities/logger_metadata.dart';
import '../../../features/auth/services/auth_provider_cognito.dart';
import '../../../features/auth/services/auth_storage.dart';
import '../../../support/extensions/async_result_exception.dart';
import '../../../support/utils/mobile_router.dart';
import '../../../support/utils/session_manager.dart';
import '../logger/api_logging_interceptor.dart';
import '../logger/logger_service.dart';
import 'async_result_client.dart';

class TokenExpiredDioException {
  final Dio dio;
  final AuthStorage authStorage;

  bool _isRefreshing = false;
  bool _isLoggingOut = false;

  Completer<void>? _refreshCompleter;
  Completer<void>? _logoutCompleter;

  TokenExpiredDioException(this.dio, this.authStorage) {
    dio.interceptors.add(
      InterceptorsWrapper(onRequest: _onRequest, onError: _onError),
    );
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_isLoggingOut) {
      return _cancelRequest(options, handler, 'Usuário está deslogando.');
    }

    if (_isRefreshing) {
      try {
        await _refreshCompleter!.future;
      } on Exception catch (_) {
        return _cancelRequest(options, handler, 'Erro ao aguardar refresh.');
      }

      if (_isLoggingOut) {
        return _cancelRequest(options, handler, 'Logout após refresh.');
      }
    }

    final tokensResult = await authStorage.getTokens();

    final token = tokensResult.getOrNull()?.token;

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    } else {
      LoggerService.error(
        'TokenExpiredDioException: token = $token',
        metadata: LoggerMetadata(
          resource: 'TokenExpiredDioException',
          additionalData: {
            'token': token,
            'uri': options.uri.toString(),
            'tokensResult.isError': tokensResult.isError(),
          },
        ),
      );
    }

    handler.next(options);
  }

  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response?.statusCode != 401 || _isLoggingOut) {
      return handler.next(error);
    }

    AsyncResult<Unit> refreshResult;

    try {
      refreshResult = _handleRefreshOrLogout();
    } on Exception catch (_) {
      return _cancelRequest(
        error.requestOptions,
        handler,
        'Falha no refresh/logout.',
      );
    }

    if (await refreshResult.isError()) {
      return _cancelRequest(
        error.requestOptions,
        handler,
        'Token inválido após refresh.',
      );
    }

    final token = (await authStorage.getTokens()).getOrNull()?.token;

    if (token == null) {
      return _cancelRequest(
        error.requestOptions,
        handler,
        'Token ausente após refresh.',
      );
    }

    final cloned = await _retryRequest(error.requestOptions, token);
    handler.resolve(cloned);
  }

  AsyncResult<Unit> _handleRefreshOrLogout() async {
    if (_isRefreshing) {
      await _refreshCompleter!.future;
      return const Success(unit);
    }

    _isRefreshing = true;
    _refreshCompleter ??= Completer<void>();

    final result = await _tryRefreshToken();

    _isRefreshing = false;

    if (!_refreshCompleter!.isCompleted) {
      _refreshCompleter!.complete();
    }

    if (!result.isError()) return result;

    if (_isLoggingOut) {
      await _logoutCompleter!.future;
      return Failure(Exception('Logout em andamento'));
    }

    _isLoggingOut = true;
    _logoutCompleter ??= Completer<void>();

    
    try {
      await SessionManager.instance.deleteSessionWithoutRedirect();

      await authStorage.deleteUser();
      
      await authStorage.saveToken(token: null, refreshToken: null);
      
      LoggerService.debug(
        'Sessão limpa após falha no refresh do token',
        metadata: const LoggerMetadata(
          resource: 'TokenExpiredDioException',
          additionalData: {'action': 'logout_after_token_refresh_failed'},
        ),
      );
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao limpar sessão após falha no refresh',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'TokenExpiredDioException',
          additionalData: {'action': 'logout_after_token_refresh_failed'},
        ),
      );

      
      await SessionManager.instance.deleteSessionWithoutRedirect();
    }
    
    MobileRouter.redirectToAuthentication();

    if (!_logoutCompleter!.isCompleted) {
      _logoutCompleter!.complete();
    }

    return Failure(Exception('Logout executado'));
  }

  Future<Response<dynamic>> _retryRequest(RequestOptions opts, String token) {
    final options = Options(
      method: opts.method,
      headers: {...opts.headers, 'Authorization': 'Bearer $token'},
    );

    return dio.request(
      opts.path,
      data: opts.data,
      queryParameters: opts.queryParameters,
      options: options,
    );
  }

  AsyncResult<Unit> _tryRefreshToken() async {
    final tokens = await authStorage.getTokens();
    final refreshToken = tokens.getOrNull()?.refreshToken;

    if (tokens.isError() || refreshToken == null) {
      return Failure(Exception('Refresh token ausente'));
    }

    final result = await AuthProviderCognito(
      dio: Dio(),
    ).refreshToken(refreshToken: refreshToken);

    final data = result.getOrNull();

    if (result.isError() || data == null) {
      LoggerService.error(
        'Falha ao renovar token',
        metadata: LoggerMetadata(
          resource: 'TokenExpiredDioException',
          additionalData: {'refreshToken': refreshToken},
        ),
      );

      return Failure(Exception('Falha ao renovar token'));
    }

    return await authStorage.saveToken(
      refreshToken: data.refreshToken,
      token: data.accessToken,
    );
  }

  Future<void> _cancelRequest(
    RequestOptions opts,
    dynamic handler,
    String message,
  ) {
    final exception = DioException(
      requestOptions: opts,
      error: message,
      type: DioExceptionType.cancel,
    );

    if (handler is RequestInterceptorHandler) {
      handler.reject(exception);
    } else if (handler is ErrorInterceptorHandler) {
      handler.reject(exception);
    }

    return Future.value();
  }
}

base class BaseAsyncResultDioClient implements AsyncResultClient {
  final Dio dio;
  final AuthStorage authStorage;

  BaseAsyncResultDioClient(BaseOptions options, this.authStorage)
    : dio = Dio(options) {
    dio.options = options;

    dio.interceptors.add(
      InterceptorsWrapper(
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (error, handler) {
          if (error.type == DioExceptionType.unknown &&
              error.error?.toString().contains('is not a subtype of type') ==
                  true) {
            LoggerService.error(
              'Erro ao processar resposta do servidor: ${error.error}',
              metadata: LoggerMetadata(
                resource: 'BaseAsyncResultDioClient',
                additionalData: {
                  'error': error.toString(),
                  'error.type': error.type.toString(),
                  'error.error': error.error?.toString(),
                },
              ),
            );
          }
          handler.next(error);
        },
      ),
    );

    TokenExpiredDioException(dio, authStorage);

    dio.interceptors.add(
      ApiLoggingInterceptor(sessionManager: SessionManager.instance),
    );
  }

  @override
  AsyncResult<Response> get(
    String resource, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      // ✅ CORREÇÃO: Usa ResponseType.plain para evitar parse automático problemático
      // Parse manual permite tratar List, Map e String de forma adequada
      final response = await dio.get<String>(
        resource,
        queryParameters: queryParameters,
        options: Options(
          headers: headers != null ? {...headers} : null,
          contentType: 'application/json',
          responseType: ResponseType.plain,  // ✅ Plain evita parse automático
          validateStatus: (status) => status != null && status < 500,
        ),
      );

      // ✅ Parse manual da resposta para suportar List e Map
      if (response.statusCode != null && response.statusCode! < 400) {
        final rawData = response.data?.trim() ?? '';
        
        dynamic parsedData;
        
        if (rawData.isEmpty) {
          parsedData = null;
        } else {
          try {
            parsedData = jsonDecode(rawData);
          } on FormatException catch (e) {
            LoggerService.warn(
              'Resposta não é JSON válido, retornando como string',
              metadata: LoggerMetadata(
                resource: 'BaseAsyncResultDioClient',
                additionalData: {
                  'endpoint': resource,
                  'error': e.toString(),
                },
              ),
            );
            parsedData = rawData;
          }
        }

        // Cria response com data parseado corretamente
        final parsedResponse = Response<dynamic>(
          data: parsedData,
          headers: response.headers,
          requestOptions: response.requestOptions,
          statusCode: response.statusCode,
          statusMessage: response.statusMessage,
          isRedirect: response.isRedirect,
          redirects: response.redirects,
          extra: response.extra,
        );

        return Success(parsedResponse);
      }

      return Success(response);
    } on DioException catch (e) {
      final errorResponse = e.response;

      if (errorResponse != null && errorResponse.statusCode != null) {
        final errorData = errorResponse.data;

        String? errorMessage;

        if (errorData is Map) {
          errorMessage =
              errorData['message'] ??
              errorData['error']?['message'] ??
              errorData['error'];
        } else if (errorData is String) {
          errorMessage = errorData;
        } else if (errorData is List) {
          errorMessage = 'Erro ao processar resposta do servidor';
        }

        return Failure(
          AsyncResultException(
            errorMessage ?? 'Erro ${errorResponse.statusCode}',
          ),
        );
      }

      if (e.error != null &&
          e.error.toString().contains('is not a subtype of type')) {
        try {
          final tokensResult = await authStorage.getTokens();
          final token = tokensResult.getOrNull()?.token;

          final requestHeaders = <String, dynamic>{
            ...dio.options.headers,
            if (headers != null) ...headers,
            if (token != null && token.isNotEmpty)
              'Authorization': 'Bearer $token',
          };

          final recoveryDio = Dio(
            BaseOptions(
              baseUrl: dio.options.baseUrl,
              headers: requestHeaders,
              contentType: 'application/json',
              responseType: ResponseType.plain,
              validateStatus: (status) => status != null && status < 500,
              followRedirects: true,
            ),
          );

          recoveryDio.interceptors.clear();

          final rawResponse = await recoveryDio.get<String>(
            resource,
            queryParameters: queryParameters,
            options: Options(
              responseType: ResponseType.plain,
              validateStatus: (status) => status != null && status < 500,
            ),
          );

          if (rawResponse.statusCode != null && rawResponse.statusCode! < 400) {
            // ✅ Valida se a resposta não está vazia antes de fazer parse
            final rawData = rawResponse.data?.trim() ?? '';
            
            dynamic jsonData;
            
            if (rawData.isEmpty) {
              // API retornou string vazia - tratar como null
              LoggerService.warn(
                'API retornou resposta vazia para $resource',
                metadata: LoggerMetadata(
                  resource: 'BaseAsyncResultDioClient',
                  additionalData: {
                    'endpoint': resource,
                    'status_code': rawResponse.statusCode,
                    'action': 'empty_response_handled',
                  },
                ),
              );
              jsonData = null;
            } else {
              // Tenta fazer parse do JSON
              try {
                jsonData = jsonDecode(rawData);
              } on FormatException catch (e) {
                LoggerService.error(
                  'Erro ao fazer parse do JSON: ${e.message}',
                  metadata: LoggerMetadata(
                    resource: 'BaseAsyncResultDioClient',
                    additionalData: {
                      'endpoint': resource,
                      'raw_data_preview': rawData.length > 100 
                          ? '${rawData.substring(0, 100)}...' 
                          : rawData,
                      'error': e.toString(),
                    },
                  ),
                );
                // Retorna string original se não conseguir fazer parse
                jsonData = rawData;
              }
            }

            final fixedResponse = Response<dynamic>(
              data: jsonData,
              headers: rawResponse.headers,
              requestOptions: RequestOptions(
                path: resource,
                method: 'GET',
                baseUrl: dio.options.baseUrl,
                queryParameters: queryParameters,
                headers: {
                  ...dio.options.headers,
                  if (headers != null) ...headers,
                },
              ),
              statusCode: rawResponse.statusCode,
              statusMessage: rawResponse.statusMessage,
              isRedirect: rawResponse.isRedirect,
              redirects: rawResponse.redirects,
              extra: rawResponse.extra,
            );

            return Success(fixedResponse);
          }
        } on DioException catch (recoveryError, stacktrace) {
          LoggerService.error(
            'Erro ao processar resposta do servidor: ${recoveryError.error}',
            metadata: LoggerMetadata(
              resource: 'BaseAsyncResultDioClient',
              additionalData: {
                'error': recoveryError.toString(),
                'stacktrace': stacktrace.toString(),
              },
            ),
          );
        } on Exception catch (recoveryError, stacktrace) {
          LoggerService.error(
            'Erro ao processar resposta do servidor: ${recoveryError.toString()}',
            metadata: LoggerMetadata(
              resource: 'BaseAsyncResultDioClient',
              additionalData: {
                'error': recoveryError.toString(),
                'stacktrace': stacktrace.toString(),
              },
            ),
          );
        }
      }

      return Failure(
        AsyncResultException(
          e.message ??
              e.error?.toString() ??
              'Erro de rede ao realizar requisição',
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao processar resposta do servidor: ${e.toString()}',
        metadata: LoggerMetadata(
          resource: 'BaseAsyncResultDioClient',
          additionalData: {
            'error': e.toString(),
            'stacktrace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro inesperado: $e'));
    }
  }

  @override
  AsyncResult<Response> post(
    String resource, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    try {
      final response = await dio.post(
        resource,
        data: body,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (e) {
      final errorResponse = e.response;
      final errorData = errorResponse?.data['error'];
      final errorDataMessage = errorData?['message'];
      final errorMessage = errorResponse?.data['message'];

      return Failure(
        AsyncResultException(
          errorMessage ?? errorDataMessage ?? 'Ocorreu um erro inesperado',
        ),
      );
    } on Exception {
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
      final response = await dio.put(
        resource,
        data: body,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (e) {
      final errorResponse = e.response;
      final errorData = errorResponse?.data['error'];
      final errorDataMessage = errorData?['message'];
      final errorMessage = errorResponse?.data['message'];

      return Failure(
        AsyncResultException(
          errorMessage ?? errorDataMessage ?? 'Ocorreu um erro inesperado',
        ),
      );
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
      final response = await dio.patch(
        resource,
        data: body,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (e) {
      final errorResponse = e.response;
      final errorData = errorResponse?.data['error'];
      final errorDataMessage = errorData?['message'];
      final errorMessage = errorResponse?.data['message'];

      // Log detalhado do erro
      LoggerService.error(
        'Erro PATCH: ${e.message}',
        error: e,
        metadata: LoggerMetadata(
          resource: 'BaseAsyncResultDioClient',
          additionalData: {
            'endpoint': resource,
            'status_code': errorResponse?.statusCode,
            'response_data': errorResponse?.data,
            'error_type': e.type.toString(),
          },
        ),
      );

      return Failure(
        AsyncResultException(
          errorMessage ?? errorDataMessage ?? 'Ocorreu um erro inesperado',
        ),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro inesperado PATCH: ${e.toString()}',
        error: e,
        metadata: LoggerMetadata(
          resource: 'BaseAsyncResultDioClient',
          additionalData: {
            'endpoint': resource,
            'stackTrace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }

  @override
  AsyncResult<Response> delete(
    String resource, {
    Map<String, String>? headers,
  }) async {
    try {
      final response = await dio.delete(
        resource,
        options: Options(headers: headers),
      );

      return Success(response);
    } on DioException catch (e) {
      final errorResponse = e.response;
      final errorData = errorResponse?.data['error'];
      final errorDataMessage = errorData?['message'];
      final errorMessage = errorResponse?.data['message'];

      return Failure(
        AsyncResultException(
          errorMessage ?? errorDataMessage ?? 'Ocorreu um erro inesperado',
        ),
      );
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }
}
