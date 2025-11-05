import 'dart:async';
import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../config/router/app_router.dart';
import '../../../../config/router/routes/auth_routes.dart';
import '../../../../core/domain/entities/logger_metadata.dart';
import '../../../../domain/entities/user.entity.dart';
import '../../../../shared/services/logger/logger_service.dart';
import '../../../../shared/services/v2/async_result_client.dart';
import '../../../../support/remote_config/remote_config_provider.dart';
import '../../../../support/remote_config/remote_config_values.dart';
import '../../../../support/utils/session_manager.dart';
import '../../domain/dtos/credentials.dart';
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
  }) : _dio = dio,
       _painelAdminclient = painelAdminclient,
       _apiClient = apiClient,
       _authStorage = authStorage;

  @override
  AsyncResult<LoggedUser> getUser() {
    throw UnimplementedError();
  }

  bool _isChangePasswordError(
    ResultDart<AuthProviderResponse, Exception> response,
  ) {
    return response.isError() &&
        response.exceptionOrNull() is ChangePasswordException;
  }

  bool _isInvalidCredentialsError(
    ResultDart<AuthProviderResponse, Exception> response,
  ) {
    return response.isError() &&
        response.exceptionOrNull() is InvalidCredentialsException;
  }

  bool _isPasswordResetRequiredError(
    ResultDart<AuthProviderResponse, Exception> response,
  ) {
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

  void redirectToChangePassword(String email, String? session) {
    final context = AppRouter.currentContext;
    if (context != null) {
      ChangePasswordRoute(
        email: email,
        session: session,
      ).push(context);
    }
  }

  AsyncResult<AuthResponse> _loginRequest(Credentials credentials) async {
    try {
      final remoteConfig = RemoteConfigProvider.instance;
      final useCognitoAuth = remoteConfig.getBoolean(
        RemoteConfigValues.useCognitoAuth.valueKey,
      );

      AuthProvider provider;

      if (useCognitoAuth) {
        provider = AuthProviderCognito(dio: _dio);
      } else {
        provider = AuthProviderLegacy(dio: _dio);
      }

      final response = await provider.initiateAuth(
        email: credentials.email,
        password: credentials.password,
      );

      if (_isChangePasswordError(response)) {
        LoggerService.error(
          'Troca de senha necessária',
          error: response.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {
              'email': credentials.email,
              'isNewPasswordRequired': true,
            },
          ),
        );

        final exception = response.exceptionOrNull() as ChangePasswordException;

        if (!useCognitoAuth) {
          LoggerService.debug(
            'Redirecionando para a tela de sucesso de troca de senha',
            metadata: LoggerMetadata(
              resource: 'AUTH_REPOSITORY_IMPL',
              additionalData: {
                'email': credentials.email,
                'isNewPasswordRequired': true,
                'provider': provider.runtimeType.toString(),
              },
            ),
          );

          final context = AppRouter.currentContext;
          if (context != null) {
            ChangePasswordSuccessRoute(
              email: credentials.email,
              temporaryPassword: credentials.password,
            ).push(context);
          }
        } else {
          final context = AppRouter.currentContext;
          if (context != null) {
            ChangePasswordRoute(
              email: credentials.email,
              session: exception.session,
              isNewPasswordRequired: true,
            ).push(context);
          }
        }

        return Failure(response.exceptionOrNull()!);
      }

      if (_isInvalidCredentialsError(response)) {
        LoggerService.error(
          'Credenciais inválidas',
          error: response.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {'email': credentials.email},
          ),
        );

        return Failure(response.exceptionOrNull()!);
      }

      if (_isPasswordResetRequiredError(response)) {
        LoggerService.error(
          'Reset de senha necessário',
          error: response.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {'email': credentials.email},
          ),
        );

        final responseForgotPassowrd = await provider.forgotPassword(
          email: credentials.email,
        );

        if (responseForgotPassowrd.isError()) {
          LoggerService.error(
            'Erro ao solicitar reset de senha',
            error: responseForgotPassowrd.exceptionOrNull(),
            metadata: LoggerMetadata(
              resource: 'AUTH_REPOSITORY_IMPL',
              additionalData: {'email': credentials.email},
            ),
          );

          return Failure(responseForgotPassowrd.exceptionOrNull()!);
        }

        final context = AppRouter.currentContext;
        if (context != null) {
          ChangePasswordRoute(
            email: credentials.email,
            otp: true,
          ).push(context);
        }

        return Failure(response.exceptionOrNull()!);
      }

      final accessToken = response.getOrNull()?.accessToken;
      final refreshToken = response.getOrNull()?.refreshToken;

      if (accessToken == null || refreshToken == null) {
        LoggerService.error(
          'Autenticação falhou - tokens ausentes',
          error: response.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {
              'email': credentials.email,
              'hasAccessToken': accessToken != null,
              'hasRefreshToken': refreshToken != null,
            },
          ),
        );

        return Failure(Exception('Authentication failed - tokens ausentes'));
      }

      final saveTokenResult = await _authStorage.saveToken(
        refreshToken: refreshToken,
        token: accessToken,
      );

      if (saveTokenResult.isError()) {
        LoggerService.error(
          'Erro ao salvar tokens',
          error: saveTokenResult.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {'email': credentials.email},
          ),
        );

        return Failure(Exception('Erro ao salvar tokens'));
      }

      final myselfResponse = await _apiClient.get('/v3/auth/myself');

      if (myselfResponse.isError()) {
        LoggerService.error(
          'Erro ao obter dados do usuário após login',
          error: myselfResponse.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {'email': credentials.email},
          ),
        );

        return Failure(
          myselfResponse.exceptionOrNull() ?? Exception('Erro ao obter dados do usuário'),
        );
      }

      final responseData = myselfResponse.getOrNull();
      
      if (responseData == null) {
        LoggerService.error(
          'Resposta vazia ao obter dados do usuário',
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {'email': credentials.email},
          ),
        );

        return Failure(Exception('Resposta vazia ao obter dados do usuário'));
      }

      final myselfData = responseData.data;

      // Ensure myselfData is a Map, not a List or other type
      if (myselfData == null || myselfData is! Map<String, dynamic>) {
        LoggerService.error(
          'Formato de dados do usuário inválido',
          error: myselfResponse.exceptionOrNull(),
          metadata: LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {
              'email': credentials.email,
              'data_type': myselfData?.runtimeType.toString(),
              'data': myselfData?.toString(),
            },
          ),
        );

        return Failure(Exception('Formato de dados do usuário inválido'));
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
    }
  }

  @override
  AsyncResult<ResetPasswordResponse> recoveryPasswordRequest(
    String email,
  ) async {
    final remoteConfig = RemoteConfigProvider.instance;

    final useCognitoAuth = remoteConfig.getBoolean(
      RemoteConfigValues.useCognitoAuth.valueKey,
    );

    if (useCognitoAuth) {
      final provider = AuthProviderCognito(dio: Dio());
      final response = await provider.forgotPassword(email: email);

      if (_isNotAuthorizedError(response)) {
        return Failure(response.exceptionOrNull()!);
      }

      if (_isUserNotFoundError(response)) {
        final responsePainelAdmin = await _painelAdminclient.post(
          '/v3/user/reset-password',
          body: {'email': email},
        );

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
        final responsePainelAdmin = await _painelAdminclient.post(
          '/v3/user/reset-password',
          body: {'email': email},
        );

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
    final response = await _loginRequest(credentials);

    if (response.isError()) {
      final errorMessage = response.exceptionOrNull().toString();

      return Failure(Exception(errorMessage));
    }

    final authResult = response.getOrNull()!;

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

    final storage = await _authStorage.saveUser(loggedUser);

    if (storage.isError()) {
      return Failure(Exception('Error saving user'));
    }

    return Success(loggedUser);
  }

  @override
  AsyncResult<Unit> logout() async {
    try {
      // Ensure SessionManager is also cleaned up
      await SessionManager.instance.deleteSessionWithoutRedirect();
      
      // Delete user from AuthStorage
      final deletedUser = await _authStorage.deleteUser();

      if (deletedUser.isError()) {
        LoggerService.error(
          'Erro ao deletar usuário durante logout',
          error: deletedUser.exceptionOrNull(),
          metadata: const LoggerMetadata(
            resource: 'AUTH_REPOSITORY_IMPL',
            additionalData: {'action': 'logout'},
          ),
        );
      }

      // Clear the stream controller
      _streamController.add(NotLoggedUser(name: '', email: ''));

      // Ensure tokens are also deleted from AuthStorage
      final tokensResult = await _authStorage.getTokens();

      if (tokensResult.isSuccess() && tokensResult.getOrNull()?.token != null) {
        // If tokens still exist, delete them
        await _authStorage.saveToken(token: null, refreshToken: null);
      }

      LoggerService.info(
        'Logout realizado com sucesso',
        metadata: const LoggerMetadata(
          resource: 'AUTH_REPOSITORY_IMPL',
          additionalData: {'action': 'logout'},
        ),
      );

      return const Success(unit);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro durante logout',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'AUTH_REPOSITORY_IMPL',
          additionalData: {'action': 'logout'},
        ),
      );
      
      // Force clear even if there's an error
      await SessionManager.instance.deleteSessionWithoutRedirect();
      
      _streamController.add(NotLoggedUser(name: '', email: ''));
      
      return Failure(Exception('Error during logout: $e'));
    }
  }

  @override
  AsyncResult<LoggedUser> updateUserPassword(
    String session,
    String email,
    String password,
  ) async {
    final remoteConfig = RemoteConfigProvider.instance;
    final useCognitoAuth = remoteConfig.getBoolean(
      RemoteConfigValues.useCognitoAuth.valueKey,
    );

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
        Credentials(email: email, password: password),
      );

      final loginData = loginResponse.getOrNull();

      if (loginResponse.isError() || loginData == null) {
        return Failure(loginResponse.exceptionOrNull()!);
      }

      return Success(loginData);
    } else {
      try {
        final response = await _painelAdminclient.post(
          '/v3/user/update-temporary-password',
          body: {
            'email': email,
            'temporaryPassword': session,
            'newPassword': password,
          },
        );

        if (response.isError()) {
          final error = response.exceptionOrNull();

          if (error.toString().contains('Senha temporária inválida')) {
            return Failure(
              Exception(
                'Senha temporária inválida. Verifique se a senha está correta.',
              ),
            );
          } else if (error.toString().contains('Senha temporária expirada')) {
            return Failure(
              Exception(
                'Senha temporária expirada. Solicite uma nova senha temporária.',
              ),
            );
          } else if (error.toString().contains('Usuário não encontrado')) {
            return Failure(Exception('Usuário não encontrado.'));
          }

          return Failure(error!);
        }

        final loginResponse = await login(
          Credentials(email: email, password: password),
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
    final useCognitoAuth = remoteConfig.getBoolean(
      RemoteConfigValues.useCognitoAuth.valueKey,
    );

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
        Credentials(email: email, password: password),
      );

      final loginData = loginResponse.getOrNull();

      if (loginResponse.isError() || loginData == null) {
        return Failure(loginResponse.exceptionOrNull()!);
      }

      return Success(loginData);
    } else {
      try {
        final response = await _painelAdminclient.post(
          '/v3/user/update-temporary-password',
          body: {
            'email': email,
            'temporaryPassword': otpCode,
            'newPassword': password,
          },
        );

        if (response.isError()) {
          final error = response.exceptionOrNull();

          if (error.toString().contains('Senha temporária inválida')) {
            return Failure(
              Exception(
                'Senha temporária inválida. Verifique se a senha está correta.',
              ),
            );
          } else if (error.toString().contains('Senha temporária expirada')) {
            return Failure(
              Exception(
                'Senha temporária expirada. Solicite uma nova senha temporária.',
              ),
            );
          } else if (error.toString().contains('Usuário não encontrado')) {
            return Failure(Exception('Usuário não encontrado.'));
          }

          return Failure(error!);
        }

        final loginResponse = await login(
          Credentials(email: email, password: password),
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
