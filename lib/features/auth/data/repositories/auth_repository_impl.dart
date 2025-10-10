import 'dart:async';
import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../domain/entities/user.entity.dart';
import '../../../../shared/services/v2/async_result_client.dart';
import '../../../../support/utils/mobile_router.dart';
import '../../domain/dtos/credentials.dart';
import '../../services/auth_provider.dart';
import '../../services/auth_provider_cognito.dart';
import '../../services/auth_storage.dart';
import '../model/auth_response.dart';
import 'auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final _streamController = StreamController<User>.broadcast();

  final Dio _dio;
  final AuthStorage _authStorage;
  final AsyncResultClient _painelAdminclient;

  AuthRepositoryImpl({
    required Dio dio,
    required AuthStorage authStorage,
    required AsyncResultClient painelAdminclient,
  })  : _dio = dio,
        _painelAdminclient = painelAdminclient,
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
      final provider = AuthProviderCognito(dio: _dio);

      final response = await provider.initiateAuth(
        email: credentials.email,
        password: credentials.password,
      );

      if (_isChangePasswordError(response)) {
        final exception = response.exceptionOrNull() as ChangePasswordException;

        MobileRouter.pushNamed('/change-password', arguments: {
          'email': credentials.email,
          'session': exception.session,
        });

        return Failure(response.exceptionOrNull()!);
      }

      if (_isInvalidCredentialsError(response)) {
        return Failure(response.exceptionOrNull()!);
      }

      if (_isPasswordResetRequiredError(response)) {
        final responseForgotPassowrd = await provider.forgotPassword(
          email: credentials.email,
        );

        if (responseForgotPassowrd.isError()) {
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
        resetPassword: authResponseData.data['data']['resetPassword'] ?? false,
        token: accessToken,
        refreshToken: refreshToken,
      );

      return Success(
        authDTO,
      );
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  AsyncResult<ResetPasswordResponse> recoveryPasswordRequest(
      String email) async {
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
    final deletedUser = await _authStorage.deleteUser();

    if (deletedUser is Success) {
      _streamController.add(NotLoggedUser(name: '', email: ''));

      return const Success(unit);
    }

    return Failure(Exception('Error deleting user'));
  }

  AsyncResult<Unit> _recoveryPassword(String email) async {
    final provider = AuthProviderCognito(dio: Dio());
    final response = await provider.forgotPassword(email: email);

    if (response.isError()) {
      return Failure(response.exceptionOrNull()!);
    }

    return const Success(unit);
  }

  @override
  AsyncResult<LoggedUser> updateUserPassword(
    String session,
    String email,
    String password,
  ) async {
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
  }
}
