import 'dart:async';

import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../domain/entities/user.entity.dart';
import '../../../../shared/services/logger/logger.dart';
import '../../../../shared/services/v2/async_result_client.dart';
import '../../../../support/remote_config/remote_config_provider.dart';
import '../../../../support/remote_config/remote_config_values.dart';
import '../../../../support/utils/mobile_router.dart';
import '../../domain/dtos/credentials.dart';
import '../../services/auth_analytics_service.dart';
import '../../services/auth_datadog_simple.dart';
import '../../services/auth_provider.dart';
import '../../services/auth_provider_cognito.dart';
import '../../services/auth_provider_legacy.dart';
import '../../services/auth_storage.dart';
import '../model/auth_response.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final _streamController = StreamController<User>.broadcast();

  final Dio _dio;
  final AuthStorage _authStorage;
  final AsyncResultClient _painelAdminclient;
  final AsyncResultClient _apiClient;

  AuthRepositoryImpl({
    required Dio dio,
    required AuthStorage authStorage,
    required AsyncResultClient painelAdminclient,
    required AsyncResultClient apiClient,
  })  : _dio = dio,
        _painelAdminclient = painelAdminclient,
        _apiClient = apiClient,
        _authStorage = authStorage;

  @override
  AsyncResult<LoggedUser> getUser() {
    throw UnimplementedError();
  }

  bool _isChangePasswordError(
      ResultDart<AuthProviderResponse, Exception> response) {
    return response.isError() &&
        response.exceptionOrNull() is ChangePasswordException;
  }

  bool _isInvalidCredentialsError(
      ResultDart<AuthProviderResponse, Exception> response) {
    return response.isError() &&
        response.exceptionOrNull() is InvalidCredentialsException;
  }

  bool _isPasswordResetRequiredError(
      ResultDart<AuthProviderResponse, Exception> response) {
    return response.isError() &&
        response.exceptionOrNull() is PasswordResetRequiredException;
  }

  bool _isUserNotFoundError(ResultDart<Unit, Exception> response) {
    return response.isError() &&
        response.exceptionOrNull() is UserNotFoundException;
  }

  bool _isNotAuthorizedError(ResultDart<Unit, Exception> response) {
    return response.isError() &&
        response.exceptionOrNull() is NotAuthorizedException;
  }

  bool _isLimitExceededError(ResultDart<Unit, Exception> response) {
    return response.isError() &&
        response.exceptionOrNull() is LimitExceededException;
  }

  void redirectToChangePassword(
    String email,
    String? session,
  ) {
    MobileRouter.pushNamed('/change-password', arguments: {
      'email': email,
      'session': session,
    });
  }

  AsyncResult<AuthResponse> _loginRequest(Credentials credentials) async {
    try {
      final remoteConfig = RemoteConfigProvider.instance;
      final useCognitoAuth =
          remoteConfig.getBoolean(RemoteConfigValues.useCognitoAuth.valueKey);

      // Log authentication provider selection
      LoggerService.debug(
        'Provedor de autenticação selecionado',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'email': credentials.email,
            'provider': useCognitoAuth ? 'cognito' : 'legacy',
            'useCognitoAuth': useCognitoAuth,
          },
        ),
      );

      AuthProvider provider;

      if (useCognitoAuth) {
        provider = AuthProviderCognito(dio: _dio);
      } else {
        provider = AuthProviderLegacy(dio: _dio);
      }

      // Log authentication initiation
      LoggerService.debug(
        'Iniciando autenticação',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'email': credentials.email,
            'provider': useCognitoAuth ? 'cognito' : 'legacy',
          },
        ),
      );

      final response = await provider.initiateAuth(
        email: credentials.email,
        password: credentials.password,
      );

      // Log authentication response
      LoggerService.debug(
        'Resposta de autenticação recebida',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'email': credentials.email,
            'provider': useCognitoAuth ? 'cognito' : 'legacy',
            'isSuccess': response.isSuccess(),
            'isError': response.isError(),
          },
        ),
      );

      if (_isChangePasswordError(response)) {
        final exception = response.exceptionOrNull() as ChangePasswordException;

        // Log password change required
        LoggerService.warn(
          'Alteração de senha necessária',
          metadata: LoggerMetadata(
            resource: 'AUTHENTICATION',
            additionalData: {
              'email': credentials.email,
              'provider': useCognitoAuth ? 'cognito' : 'legacy',
              'errorType': 'ChangePasswordRequired',
              'hasSession': exception.session != null,
            },
          ),
        );

        if (!useCognitoAuth) {
          MobileRouter.pushNamed('/change-password/success', arguments: {
            'email': credentials.email,
            'temporaryPassword': credentials.password,
            'otp': false,
          });
        } else {
          MobileRouter.pushNamed('/change-password', arguments: {
            'email': credentials.email,
            'session': exception.session,
            'isNewPasswordRequired': true,
          });
        }

        return Failure(response.exceptionOrNull()!);
      }

      if (_isInvalidCredentialsError(response)) {
        // Log invalid credentials
        LoggerService.warn(
          'Credenciais inválidas fornecidas',
          metadata: LoggerMetadata(
            resource: 'AUTHENTICATION',
            additionalData: {
              'email': credentials.email,
              'provider': useCognitoAuth ? 'cognito' : 'legacy',
              'errorType': 'InvalidCredentials',
            },
          ),
        );
        return Failure(response.exceptionOrNull()!);
      }

      if (_isPasswordResetRequiredError(response)) {
        // Log password reset required
        LoggerService.warn(
          'Redefinição de senha necessária',
          metadata: LoggerMetadata(
            resource: 'AUTHENTICATION',
            additionalData: {
              'email': credentials.email,
              'provider': useCognitoAuth ? 'cognito' : 'legacy',
              'errorType': 'PasswordResetRequired',
            },
          ),
        );

        final responseForgotPassowrd = await provider.forgotPassword(
          email: credentials.email,
        );

        if (responseForgotPassowrd.isError()) {
          LoggerService.error(
            'Falha ao iniciar redefinição de senha',
            error: responseForgotPassowrd.exceptionOrNull(),
            metadata: LoggerMetadata(
              resource: 'AUTHENTICATION',
              additionalData: {
                'email': credentials.email,
                'provider': useCognitoAuth ? 'cognito' : 'legacy',
                'action': 'forgot_password',
              },
            ),
          );
          return Failure(responseForgotPassowrd.exceptionOrNull()!);
        }

        MobileRouter.pushNamed(
          '/change-password',
          arguments: {
            'email': credentials.email,
            'otp': true,
          },
        );

        return Failure(response.exceptionOrNull()!);
      }

      final accessToken = response.getOrNull()?.accessToken;
      final refreshToken = response.getOrNull()?.refreshToken;

      await _authStorage.saveToken(
        refreshToken: refreshToken,
        token: accessToken,
      );

      if (accessToken == null || refreshToken == null) {
        return Failure(Exception('Authentication failed'));
      }

      if (useCognitoAuth) {
        final authResponse = await _painelAdminclient.post(
          '/v3/auth/login',
          body: {
            'email': credentials.email,
            'password': credentials.password,
          },
        );

        final authResponseData = authResponse.getOrNull();

        if (authResponseData == null || authResponse.isError()) {
          return Failure(
            Exception(authResponse.exceptionOrNull()),
          );
        }

        final authDTO = AuthResponse(
          avatar: authResponseData.data['data']['avatar'] ?? '',
          crm: authResponseData.data['data']['crm'] ?? '',
          email: credentials.email,
          id: authResponseData.data['data']['id'].toString(),
          name: authResponseData.data['data']['name'] ?? '',
          resetPassword:
              authResponseData.data['data']['resetPassword'] ?? false,
          token: accessToken,
          refreshToken: refreshToken,
        );

        return Success(authDTO);
      } else {
        try {
          final myselfResponse = await _apiClient.get('/v3/auth/myself');

          if (myselfResponse.isError()) {
            return Failure(Exception('Failed to get user data'));
          }

          if (myselfResponse.isError()) {
            return Failure(Exception('Failed to get user data'));
          }

          final myselfData = myselfResponse.getOrNull()?.data;

          if (myselfData == null) {
            return Failure(Exception('Invalid user data format'));
          }

          final authDTO = AuthResponse(
            avatar: myselfData['avatar'] ?? '',
            crm: myselfData['crm'] ?? '',
            email: credentials.email,
            id: myselfData['id']?.toString() ?? '',
            name: myselfData['name'] ?? '',
            resetPassword: myselfData['resetPassword'] ?? false,
            token: accessToken,
            refreshToken: refreshToken,
          );

          return Success(authDTO);
        } on Exception catch (e) {
          return Failure(e);
        } on Object catch (e) {
          return Failure(Exception('Unexpected error getting user data: $e'));
        }
      }
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  AsyncResult<ResetPasswordResponse> recoveryPasswordRequest(
      String email) async {
    final remoteConfig = RemoteConfigProvider.instance;
    final useCognitoAuth =
        remoteConfig.getBoolean(RemoteConfigValues.useCognitoAuth.valueKey);

    if (useCognitoAuth) {
      final provider = AuthProviderCognito(dio: Dio());
      final response = await provider.forgotPassword(email: email);

      if (_isNotAuthorizedError(response)) {
        return Failure(response.exceptionOrNull()!);
      }

      if (_isUserNotFoundError(response)) {
        final responsePainelAdmin =
            await _painelAdminclient.post('/v3/user/reset-password', body: {
          'email': email,
        });

        if (responsePainelAdmin.isError()) {
          return Failure(responsePainelAdmin.exceptionOrNull()!);
        }

        return const Success(ResetPasswordResponse.changePassword);
      }

      if (_isLimitExceededError(response)) {
        return Failure(LimitExceededException('Limite de tentativas excedido'));
      }

      return const Success(ResetPasswordResponse.confirmForgotPassword);
    } else {
      try {
        final responsePainelAdmin =
            await _painelAdminclient.post('/v3/user/reset-password', body: {
          'email': email,
        });

        if (responsePainelAdmin.isError()) {
          return Failure(responsePainelAdmin.exceptionOrNull()!);
        }

        return const Success(ResetPasswordResponse.changePassword);
      } on Exception catch (e) {
        return Failure(e);
      } on Object catch (e) {
        return Failure(Exception('Unexpected error in password reset: $e'));
      }
    }
  }

  @override
  AsyncResult<LoggedUser> login(Credentials credentials) async {
    final stopwatch = Stopwatch()..start();

    // Log login attempt
    LoggerService.info(
      'Tentativa de login iniciada',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {
          'email': credentials.email,
          'authProvider': 'unknown', // Will be updated after provider selection
        },
      ),
    );

    final response = await _loginRequest(credentials);

    if (response.isError()) {
      final error = response.exceptionOrNull();
      final errorMessage = error.toString();

      // Track failed login performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'login',
        duration: stopwatch.elapsed,
        success: false,
        email: credentials.email,
        additionalData: {
          'errorType': error.runtimeType.toString(),
          'errorMessage': errorMessage,
        },
      );

      // Log login failure
      LoggerService.error(
        'Falha no login',
        error: error,
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'email': credentials.email,
            'errorType': error.runtimeType.toString(),
            'errorMessage': errorMessage,
          },
        ),
      );

      // Track error in Datadog RUM using simplified service
      AuthDatadogSimple.trackAuthError(
        errorMessage: errorMessage,
        errorType: 'authentication_failure',
        screen: 'login_screen',
        email: credentials.email,
        error: error,
        additionalData: {
          'operation': 'login',
          'error_class': error.runtimeType.toString(),
        },
      );

      return Failure(Exception(errorMessage));
    }

    final authResult = response.getOrNull()!;

    // Log successful authentication
    LoggerService.info(
      'Autenticação bem-sucedida',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {
          'email': credentials.email,
          'userId': authResult.id,
          'userName': authResult.name,
          'hasAvatar': authResult.avatar.isNotEmpty,
          'crm': authResult.crm,
          'resetPassword': authResult.resetPassword,
        },
      ),
    );

    final loggedUser = LoggedUser(
      id: authResult.id,
      name: authResult.name,
      email: authResult.email,
      avatar: authResult.avatar,
      crm: authResult.crm,
      resetPassword: authResult.resetPassword,
      token: authResult.token,
      refreshToken: authResult.refreshToken,
    );

    // Log user storage attempt
    LoggerService.debug(
      'Salvando usuário no armazenamento',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        userId: authResult.id,
        additionalData: {
          'email': authResult.email,
        },
      ),
    );

    final storage = await _authStorage.saveUser(loggedUser);

    if (storage.isError()) {
      LoggerService.error(
        'Falha ao salvar usuário no armazenamento',
        error: storage.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          userId: authResult.id,
          additionalData: {
            'email': authResult.email,
          },
        ),
      );
      return Failure(Exception('Error saving user'));
    }

    // Track successful login performance
    AuthAnalyticsService.trackAuthPerformance(
      operation: 'login',
      duration: stopwatch.elapsed,
      success: true,
      userId: authResult.id,
      email: authResult.email,
      additionalData: {
        'userName': authResult.name,
        'hasAvatar': authResult.avatar.isNotEmpty,
        'crm': authResult.crm,
      },
    );

    // Track successful login in Datadog RUM
    AuthDatadogSimple.trackAuthUserAction(
      action: 'login_success',
      screen: 'login_screen',
      userId: authResult.id,
      additionalData: {
        'email': authResult.email,
        'userName': authResult.name,
        'duration_ms': stopwatch.elapsed.inMilliseconds,
      },
    );

    // Log successful login completion
    LoggerService.info(
      'Login concluído com sucesso',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        userId: authResult.id,
        additionalData: {
          'email': authResult.email,
          'userName': authResult.name,
        },
      ),
    );

    return Success(loggedUser);
  }

  @override
  AsyncResult<Unit> logout() async {
    final stopwatch = Stopwatch()..start();

    // Log logout attempt
    LoggerService.info(
      'Tentativa de logout iniciada',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {
          'action': 'logout',
        },
      ),
    );

    final deletedUser = await _authStorage.deleteUser();

    if (deletedUser is Success) {
      // Track successful logout performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'logout',
        duration: stopwatch.elapsed,
        success: true,
        additionalData: {
          'action': 'logout',
          'result_status': 'success',
        },
      );

      // Log successful logout
      LoggerService.info(
        'Logout concluído com sucesso',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'action': 'logout',
            'result_status': 'success',
          },
        ),
      );

      _streamController.add(NotLoggedUser(name: '', email: ''));

      return const Success(unit);
    }

    // Track failed logout performance
    AuthAnalyticsService.trackAuthPerformance(
      operation: 'logout',
      duration: stopwatch.elapsed,
      success: false,
      additionalData: {
        'action': 'logout',
        'result_status': 'failed',
        'error': deletedUser.exceptionOrNull()?.toString(),
      },
    );

    // Log logout failure
    LoggerService.error(
      'Falha no logout - erro ao deletar usuário',
      error: deletedUser.exceptionOrNull(),
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {
          'action': 'logout',
          'result_status': 'failed',
        },
      ),
    );

    return Failure(Exception('Error deleting user'));
  }

  AsyncResult<Unit> _recoveryPassword(String email) async {
    final stopwatch = Stopwatch()..start();

    // Log password recovery attempt
    LoggerService.info(
      'Tentativa de recuperação de senha iniciada',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {
          'action': 'password_recovery',
          'email': email,
        },
      ),
    );

    final provider = AuthProviderCognito(dio: Dio());
    final response = await provider.forgotPassword(email: email);

    if (response.isError()) {
      // Track failed password recovery performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'password_recovery',
        duration: stopwatch.elapsed,
        success: false,
        email: email,
        additionalData: {
          'action': 'password_recovery',
          'result_status': 'failed',
          'error': response.exceptionOrNull()?.toString(),
        },
      );

      // Log password recovery failure
      LoggerService.error(
        'Falha na recuperação de senha',
        error: response.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'action': 'password_recovery',
            'email': email,
            'result_status': 'failed',
          },
        ),
      );
      return Failure(response.exceptionOrNull()!);
    }

    // Track successful password recovery performance
    AuthAnalyticsService.trackAuthPerformance(
      operation: 'password_recovery',
      duration: stopwatch.elapsed,
      success: true,
      email: email,
      additionalData: {
        'action': 'password_recovery',
        'result_status': 'success',
      },
    );

    // Log successful password recovery
    LoggerService.info(
      'Recuperação de senha concluída com sucesso',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        additionalData: {
          'action': 'password_recovery',
          'email': email,
          'result_status': 'success',
        },
      ),
    );

    return const Success(unit);
  }

  @override
  AsyncResult<LoggedUser> updateUserPassword(
    String session,
    String email,
    String password,
  ) async {
    final remoteConfig = RemoteConfigProvider.instance;
    final useCognitoAuth =
        remoteConfig.getBoolean(RemoteConfigValues.useCognitoAuth.valueKey);

    if (useCognitoAuth) {
      final provider = AuthProviderCognito(dio: _dio);

      final response = await provider.respondToAuthChallenge(
        email: email,
        password: password,
        session: session,
      );

      if (response.isError()) {
        return Failure(response.exceptionOrNull()!);
      }

      final authResponse = response.getOrNull();

      if (authResponse == null) {
        return Failure(Exception('Error updating password'));
      }

      await _authStorage.saveToken(
        refreshToken: authResponse.refreshToken,
        token: authResponse.accessToken,
      );

      final loginResponse = await login(
        Credentials(
          email: email,
          password: password,
        ),
      );

      final loginData = loginResponse.getOrNull();

      if (loginResponse.isError() || loginData == null) {
        return Failure(loginResponse.exceptionOrNull()!);
      }

      return Success(loginData);
    } else {
      try {
        final response = await _painelAdminclient
            .post('/v3/user/update-temporary-password', body: {
          'email': email,
          'temporaryPassword': session,
          'newPassword': password,
        });

        if (response.isError()) {
          final error = response.exceptionOrNull();

          if (error.toString().contains('Senha temporária inválida')) {
            return Failure(
              Exception(
                  'Senha temporária inválida. Verifique se a senha está correta.'),
            );
          } else if (error.toString().contains('Senha temporária expirada')) {
            return Failure(Exception(
                'Senha temporária expirada. Solicite uma nova senha temporária.'));
          } else if (error.toString().contains('Usuário não encontrado')) {
            return Failure(Exception('Usuário não encontrado.'));
          }

          return Failure(error!);
        }

        final loginResponse = await login(
          Credentials(
            email: email,
            password: password,
          ),
        );

        final loginData = loginResponse.getOrNull();

        if (loginResponse.isError() || loginData == null) {
          return Failure(loginResponse.exceptionOrNull()!);
        }

        return Success(loginData);
      } on Exception catch (e) {
        return Failure(e);
      } on Object catch (e) {
        return Failure(Exception('Unexpected error in password change: $e'));
      }
    }
  }

  @override
  Stream<User> userObserver() {
    return _streamController.stream;
  }

  @override
  void dispose() {
    _streamController.close();
  }

  @override
  AsyncResult<LoggedUser> updateUserPasswordByAccessToken({
    required String otpCode,
    required String password,
    required String email,
  }) async {
    final remoteConfig = RemoteConfigProvider.instance;
    final useCognitoAuth =
        remoteConfig.getBoolean(RemoteConfigValues.useCognitoAuth.valueKey);

    if (useCognitoAuth) {
      final provider = AuthProviderCognito(dio: _dio);

      final response = await provider.confirmForgotPassword(
        otpCode: otpCode,
        newPassword: password,
        email: email,
      );

      if (response.isError()) {
        return Failure(response.exceptionOrNull()!);
      }

      final authResponse = response.getOrNull();

      if (authResponse == null) {
        return Failure(Exception('Error updating password'));
      }

      await _authStorage.saveToken(
        refreshToken: authResponse.refreshToken,
        token: authResponse.accessToken,
      );

      final loginResponse = await login(
        Credentials(
          email: email,
          password: password,
        ),
      );

      final loginData = loginResponse.getOrNull();

      if (loginResponse.isError() || loginData == null) {
        return Failure(loginResponse.exceptionOrNull()!);
      }

      return Success(loginData);
    } else {
      try {
        final response = await _painelAdminclient
            .post('/v3/user/update-temporary-password', body: {
          'email': email,
          'temporaryPassword': otpCode,
          'newPassword': password,
        });

        if (response.isError()) {
          final error = response.exceptionOrNull();

          if (error.toString().contains('Senha temporária inválida')) {
            return Failure(Exception(
                'Senha temporária inválida. Verifique se a senha está correta.'));
          } else if (error.toString().contains('Senha temporária expirada')) {
            return Failure(Exception(
                'Senha temporária expirada. Solicite uma nova senha temporária.'));
          } else if (error.toString().contains('Usuário não encontrado')) {
            return Failure(Exception('Usuário não encontrado.'));
          }

          return Failure(error!);
        }

        final loginResponse = await login(
          Credentials(
            email: email,
            password: password,
          ),
        );

        final loginData = loginResponse.getOrNull();

        if (loginResponse.isError() || loginData == null) {
          return Failure(loginResponse.exceptionOrNull()!);
        }

        return Success(loginData);
      } on Exception catch (e) {
        return Failure(e);
      } on Object catch (e) {
        return Failure(Exception('Unexpected error in password change: $e'));
      }
    }
  }
}
