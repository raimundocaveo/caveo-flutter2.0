import 'dart:async';
import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../domain/entities/user.entity.dart';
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

  AuthRepositoryImpl({
    required Dio dio,
    required AuthStorage authStorage,
  })  : _dio = dio,
        _authStorage = authStorage;

  @override
  AsyncResult<LoggedUser> getUser() {
    throw UnimplementedError();
  }

  AsyncResult<AuthResponse> _loginRequest(Credentials credentials) async {
    try {
      final provider = AuthProviderCognito(dio: _dio);

      final response = await provider.initiateAuth(
        email: credentials.email,
        password: credentials.password,
      );

      if (response.isError() &&
          response.exceptionOrNull() is ChangePasswordException) {
        MobileRouter.pushNamed('/change-password', arguments: {
          'email': credentials.email,
          'session':
              (response.exceptionOrNull() as ChangePasswordException).session,
        });
        return Failure(response.exceptionOrNull()!);
      }

      if (response.isError() &&
          response.exceptionOrNull() is InvalidCredentialsException) {
        return Failure(response.exceptionOrNull()!);
      }

      final token = response.getOrNull()?.accessToken;
      final refreshToken = response.getOrNull()?.refreshToken;

      if (token == null || refreshToken == null) {
        return Failure(Exception('Authentication failed'));
      }

      return Success(
        AuthResponse(
          avatar: '',
          crm: '',
          email: credentials.email,
          id: '',
          name: '',
          resetPassword: false,
          token: token,
          refreshToken: refreshToken,
        ),
      );
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<bool> _recoveryPasswordRequest(String email) async {
    // final response =
    //     await _painelAdminclient.post('/v3/user/reset-password', body: {
    //   'email': email,
    // });

    // if (response.isError()) {
    //   return Failure(response.exceptionOrNull()!);
    // }

    return const Success(true);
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

    await _authStorage.saveToken(
      refreshToken: loggedUser.refreshToken,
      token: loggedUser.token,
    );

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

  @override
  AsyncResult<Unit> recoveryPassword(String email) async {
    final response = await _recoveryPasswordRequest(email);

    if (response.isError()) {
      return Failure(response.exceptionOrNull()!);
    }

    return const Success(unit);
  }

  @override
  AsyncResult<Unit> updateUserPassword(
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

    return const Success(unit);
  }

  @override
  Stream<User> userObserver() {
    return _streamController.stream;
  }

  @override
  void dispose() {
    _streamController.close();
  }
}
