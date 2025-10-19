import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../api/setup/api_provider.dart' as api;
import '../../../../api/setup/endpoint.dart';
import '../../../../shared/services/logger/logger.dart';
import 'auth_provider.dart';

final class AuthProviderLegacy implements AuthProvider {
  final api.ApiProvider _apiProvider = api.ApiProvider();

  AuthProviderLegacy({
    required Dio dio,
  });

  @override
  AsyncResult<AuthProviderResponse> initiateAuth({
    required String email,
    required String password,
  }) async {
    final stopwatch = Stopwatch()..start();

    LoggerService.debug(
      '🔐 Legacy Auth: Initiating authentication',
      metadata: LoggerMetadata(
        resource: 'AUTH_PROVIDER_LEGACY',
        request: {
          'email': email,
          'has_password': password.isNotEmpty,
          'password_length': password.length,
        },
        additionalData: {
          'provider': 'legacy',
          'endpoint': '/v3/auth/login',
          'timestamp': DateTime.now().toIso8601String(),
        },
      ),
    );

    try {
      final endpoint = Endpoint(
        version: 'v3',
        path: '/auth/login',
        method: Method.post,
        data: {
          'email': email,
          'password': password,
        },
      );

      final response = await _apiProvider.requestAsync(endpoint: endpoint);

      if (response is Exception) {
        LoggerService.error(
          '❌ Legacy Auth: API request failed',
          error: response,
          metadata: LoggerMetadata(
            resource: 'AUTH_PROVIDER_LEGACY',
            additionalData: {
              'provider': 'legacy',
              'duration_ms': stopwatch.elapsed.inMilliseconds,
              'error_type': response.runtimeType.toString(),
            },
          ),
        );

        return Failure(response);
      }

      dynamic responseData;

      if (response is Map<String, dynamic>) {
        responseData = response;
      } else {
        responseData = response.data;
      }

      LoggerService.debug(
        '📥 Legacy Auth: Received response data',
        metadata: LoggerMetadata(
          resource: 'AUTH_PROVIDER_LEGACY',
          response: {
            'has_data': responseData != null,
            'data_type': responseData.runtimeType.toString(),
            'has_user': responseData?['user'] != null,
            'has_error': responseData?['error'] != null,
            'reset_password': responseData?['user']?['resetPassword'],
          },
          additionalData: {
            'provider': 'legacy',
            'duration_ms': stopwatch.elapsed.inMilliseconds,
          },
        ),
      );

      if (responseData == null) {
        LoggerService.error(
          '❌ Legacy Auth: No data received from server',
          metadata: LoggerMetadata(
            resource: 'AUTH_PROVIDER_LEGACY',
            additionalData: {
              'provider': 'legacy',
              'duration_ms': stopwatch.elapsed.inMilliseconds,
            },
          ),
        );

        return Failure(Exception('Authentication failed - no data received'));
      }

      if (responseData['user']?['resetPassword'] == true) {
        final temporaryPassword = responseData['user']?['temporaryPassword'] ??
            responseData['temporaryPassword'] ??
            responseData['tempPassword'];

        LoggerService.info(
          '🔄 Legacy Auth: Password reset required',
          metadata: LoggerMetadata(
            resource: 'AUTH_PROVIDER_LEGACY',
            additionalData: {
              'provider': 'legacy',
              'has_temp_password': temporaryPassword.isNotEmpty,
              'duration_ms': stopwatch.elapsed.inMilliseconds,
            },
          ),
        );

        return Failure(
          ChangePasswordException(
            'Change password required',
            temporaryPassword,
          ),
        );
      }

      if (responseData['error'] != null) {
        LoggerService.error(
          '❌ Legacy Auth: Invalid credentials',
          metadata: LoggerMetadata(
            resource: 'AUTH_PROVIDER_LEGACY',
            additionalData: {
              'provider': 'legacy',
              'error_message': responseData['error'].toString(),
              'duration_ms': stopwatch.elapsed.inMilliseconds,
            },
          ),
        );

        return Failure(
          InvalidCredentialsException('E-mail ou senha inválidos'),
        );
      }

      final userData = responseData['user'];

      if (userData == null) {
        LoggerService.error(
          '❌ Legacy Auth: Missing user data in response',
          metadata: LoggerMetadata(
            resource: 'AUTH_PROVIDER_LEGACY',
            additionalData: {
              'provider': 'legacy',
              'duration_ms': stopwatch.elapsed.inMilliseconds,
            },
          ),
        );

        return Failure(
          Exception('Invalid response format - missing user data'),
        );
      }

      final authResponse = AuthProviderResponse(
        accessToken: userData['token'] ?? userData['accessToken'] ?? '',
        idToken: userData['token'] ?? userData['idToken'] ?? '',
        refreshToken: userData['refreshToken'] ?? '',
        expiresIn: 365 * 24 * 3600,
        tokenType: 'Bearer',
      );

      LoggerService.info(
        '✅ Legacy Auth: Authentication successful',
        metadata: LoggerMetadata(
          resource: 'AUTH_PROVIDER_LEGACY',
          additionalData: {
            'provider': 'legacy',
            'has_access_token': authResponse.accessToken?.isNotEmpty ?? false,
            'has_refresh_token': authResponse.refreshToken?.isNotEmpty ?? false,
            'token_type': authResponse.tokenType,
            'expires_in': authResponse.expiresIn,
            'duration_ms': stopwatch.elapsed.inMilliseconds,
          },
        ),
      );

      return Success(authResponse);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    } on Object catch (e) {
      return Failure(Exception('Unexpected error during authentication: $e'));
    }
  }

  @override
  AsyncResult<AuthProviderResponse> respondToAuthChallenge({
    required String email,
    required String password,
    required String session,
  }) async {
    return Failure(
      Exception('Challenge response not supported in legacy auth'),
    );
  }

  @override
  AsyncResult<AuthProviderResponse> refreshToken({
    required String refreshToken,
  }) async {
    return Failure(
      Exception('Token refresh not supported in legacy auth'),
    );
  }

  @override
  AsyncResult<Unit> forgotPassword({required String email}) async {
    try {
      final endpoint = Endpoint(
        version: 'v3',
        path: '/user/reset-password',
        method: Method.post,
        data: {
          'email': email,
        },
      );

      final response = await _apiProvider.requestAsync(endpoint: endpoint);

      if (response is Exception) {
        return Failure(response);
      }

      return const Success(unit);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    } on Object catch (e) {
      return Failure(Exception('Unexpected error during password reset: $e'));
    }
  }

  @override
  AsyncResult<AuthProviderResponse> confirmForgotPassword({
    required String otpCode,
    required String newPassword,
    required String email,
  }) async {
    return Failure(
      Exception('OTP-based password reset not supported in legacy auth'),
    );
  }
}
