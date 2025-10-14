import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../.env.dart' as env;
import 'auth_provider.dart';

final class _CognitoHeaders {
  static const String contentType = 'application/x-amz-json-1.1';
  static const String targetInitiateAuth =
      'AWSCognitoIdentityProviderService.InitiateAuth';
  static const String respondToAuthChallenge =
      'AWSCognitoIdentityProviderService.RespondToAuthChallenge';
  static const String confirmForgotPassword =
      'AWSCognitoIdentityProviderService.ConfirmForgotPassword';
  static const String forgotPassword =
      'AWSCognitoIdentityProviderService.ForgotPassword';

  static const String userAgent = 'aws-amplify/0.1.x js';

  static Map<String, String> get headersInitiateAuth => {
        'Content-Type': contentType,
        'X-Amz-Target': targetInitiateAuth,
        'X-Amz-User-Agent': userAgent,
      };

  static Map<String, String> get headersRespondToAuthChallenge => {
        'Content-Type': contentType,
        'X-Amz-Target': respondToAuthChallenge,
        'X-Amz-User-Agent': userAgent,
      };
  static Map<String, String> get headersConfirmForgotPassword => {
        'Content-Type': contentType,
        'X-Amz-Target': confirmForgotPassword,
        'X-Amz-User-Agent': userAgent,
      };

  static Map<String, String> get headersForgotPassword => {
        'Content-Type': contentType,
        'X-Amz-Target': forgotPassword,
        'X-Amz-User-Agent': userAgent,
      };
}

class CognitoPasswordChallengeResponse {
  String challengeName;
  String session;

  CognitoPasswordChallengeResponse({
    required this.challengeName,
    required this.session,
  });

  factory CognitoPasswordChallengeResponse.fromJson(Map<String, dynamic> json) {
    return CognitoPasswordChallengeResponse(
      challengeName: json['ChallengeName'],
      session: json['Session'] as String,
    );
  }
}

class CognitoAuthenticationResult {
  final String? accessToken;
  final int? expiresIn;
  final String? idToken;
  final String? refreshToken;
  final String? tokenType;

  const CognitoAuthenticationResult({
    required this.accessToken,
    required this.expiresIn,
    required this.idToken,
    required this.refreshToken,
    required this.tokenType,
  });

  factory CognitoAuthenticationResult.fromJson(Map<String, dynamic> json) {
    return CognitoAuthenticationResult(
      accessToken: json['AccessToken'],
      expiresIn: json['ExpiresIn'],
      idToken: json['IdToken'],
      refreshToken: json['RefreshToken'],
      tokenType: json['TokenType'],
    );
  }
}

enum ResetPasswordResponse {
  confirmForgotPassword,
  changePassword,
  forceChangePassword,
}

class CognitoResponse {
  CognitoAuthenticationResult? cognitoauthenticationResult;
  CognitoResponse({
    required this.cognitoauthenticationResult,
  });

  factory CognitoResponse.fromJson(Map<String, dynamic> json) {
    return CognitoResponse(
      cognitoauthenticationResult: CognitoAuthenticationResult.fromJson(
        json['AuthenticationResult'],
      ),
    );
  }
}

final class AuthProviderCognito implements AuthProvider {
  final Dio dio;
  final String _url = 'https://cognito-idp.us-east-1.amazonaws.com';

  final String _clientId = kDebugMode
      ? env.COGNITO_CLIENT_ID_STAGING
      : env.COGNITO_CLIENT_ID_PRODUCTION;

  AuthProviderCognito({
    required this.dio,
  });

  @override
  AsyncResult<AuthProviderResponse> respondToAuthChallenge({
    required String email,
    required String password,
    required String session,
  }) async {
    final data = {
      'ChallengeName': 'NEW_PASSWORD_REQUIRED',
      'ClientId': _clientId,
      'Session': session,
      'ChallengeResponses': {
        'USERNAME': email,
        'NEW_PASSWORD': password,
      }
    };

    try {
      final response = await dio.post(
        _url,
        data: json.encode(data),
        options: Options(
          headers: _CognitoHeaders.headersRespondToAuthChallenge,
        ),
      );
      
      final jsonResponse = jsonDecode(response.data);

      final cognitoResponse = CognitoResponse.fromJson(jsonResponse);

      final authResult = cognitoResponse.cognitoauthenticationResult;

      final authResponse = AuthProviderResponse(
        accessToken: authResult?.accessToken,
        idToken: authResult?.idToken,
        refreshToken: authResult?.refreshToken,
        expiresIn: authResult?.expiresIn ?? 0,
        tokenType: authResult?.tokenType,
      );

      return Success(authResponse);
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  AsyncResult<AuthProviderResponse> refreshToken({
    required String refreshToken,
  }) async {
    final data = {
      'AuthFlow': 'REFRESH_TOKEN_AUTH',
      'ClientId': _clientId,
      'AuthParameters': {
        'REFRESH_TOKEN': refreshToken,
      },
    };

    try {
      final response = await dio.post(
        _url,
        data: json.encode(data),
        options: Options(
          headers: _CognitoHeaders.headersInitiateAuth,
        ),
      );

      final jsonResponse = jsonDecode(response.data);

      final responseData = CognitoResponse.fromJson(jsonResponse);

      final authResult = responseData.cognitoauthenticationResult;

      return Success(
        AuthProviderResponse(
          accessToken: authResult?.accessToken,
          idToken: authResult?.idToken,
          refreshToken: authResult?.refreshToken,
          expiresIn: authResult?.expiresIn ?? 0,
          tokenType: authResult?.tokenType,
        ),
      );
    } on DioException catch (e) {
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  AsyncResult<AuthProviderResponse> initiateAuth({
    required String email,
    required String password,
  }) async {
    final data = {
      'AuthFlow': 'USER_PASSWORD_AUTH',
      'ClientId': _clientId,
      'AuthParameters': {'USERNAME': email, 'PASSWORD': password}
    };

    try {
      final response = await dio.post(
        _url,
        data: json.encode(data),
        options: Options(
          headers: _CognitoHeaders.headersInitiateAuth,
        ),
      );

      final jsonResponse = jsonDecode(response.data);

      if (jsonResponse['ChallengeName'] != null) {

        return Failure(
          ChangePasswordException(
            'Change password required',
            jsonResponse['Session'],
          ),
        );
      }

      final responseData = CognitoResponse.fromJson(jsonResponse);

      final authResult = responseData.cognitoauthenticationResult;
    

      final authProviderDTO = AuthProviderResponse(
        accessToken: authResult?.accessToken,
        idToken: authResult?.idToken,
        refreshToken: authResult?.refreshToken,
        expiresIn: authResult?.expiresIn ?? 0,
        tokenType: authResult?.tokenType,
      );

      return Success(authProviderDTO);
    } on DioException catch (error) {
      try {
        final response = jsonDecode(error.response?.data);
        if (response['__type'] == 'PasswordResetRequiredException') {
          return Failure(
            PasswordResetRequiredException('E-mail ou senha inválidos'),
          );
        }
      } on Exception catch (e) {
        return Failure(Exception('Erro ao iniciar autenticação'));
      }

      return Failure(InvalidCredentialsException('E-mail ou senha inválidos'));
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  AsyncResult<AuthProviderResponse> _auth({
    required String email,
    required String password,
  }) async {
    try {
      final response = await initiateAuth(
        email: email,
        password: password,
      );

      final authResponse = response.getOrNull();

      if (response.isError() || authResponse == null) {
        return Failure(response.exceptionOrNull()!);
      }
      return Success(authResponse);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  AsyncResult<AuthProviderResponse> confirmForgotPassword({
    required String otpCode,
    required String newPassword,
    required String email,
  }) async {
    final data = {
      'ClientId': _clientId,
      'Username': email,
      'ConfirmationCode': otpCode,
      'Password': newPassword,
    };



    try {
      await dio.post(
        _url,
        data: json.encode(data),
        options: Options(
          headers: _CognitoHeaders.headersConfirmForgotPassword,
        ),
      );

      final authResponse = await _auth(
        email: email,
        password: newPassword,
      );

      final authDTO = authResponse.getOrNull();

      if (authResponse.isError() || authDTO == null) {
        return Failure(authResponse.exceptionOrNull()!);
      }

      return Success(
        AuthProviderResponse(
          accessToken: authDTO.accessToken,
          idToken: authDTO.idToken,
          refreshToken: authDTO.refreshToken,
          expiresIn: authDTO.expiresIn ?? 0,
          tokenType: authDTO.tokenType,
        ),
      );
    } on DioException catch (e) {
      try {
        final response = jsonDecode(e.response?.data);

        if (response['__type'] == 'LimitExceededException') {
          return Failure(Exception('Limite de tentativas excedido'));
        }

        if (response['__type'] == 'ExpiredCodeException') {
          return Failure(Exception('Código expirado, solicite um novo código'));
        }

        if (response['__type'] == 'CodeMismatchException') {
          return Failure(Exception('Código de confirmação incorreto'));
        }
      } on Exception catch (_) {
        return Failure(Exception('Erro ao confirmar senha'));
      }
      
      return Failure(e);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  AsyncResult<Unit> forgotPassword({
    required String email,
  }) async {
    final data = {
      'ClientId': _clientId,
      'Username': email,
    };

    try {
      await dio.post(
        _url,
        data: json.encode(data),
        options: Options(
          headers: _CognitoHeaders.headersForgotPassword,
        ),
      );

      return const Success(unit);
    } on DioException catch (error) {

      try {
        final response = jsonDecode(error.response?.data);

        if (response['__type'] == 'NotAuthorizedException') {
          return Failure(NotAuthorizedException('Usuário não confirmado'));
        }

        if (response['__type'] == 'UserNotFoundException') {
          return Failure(UserNotFoundException('Usuário não encontrado'));
        }

        if (response['__type'] == 'LimitExceededException') {
          return Failure(LimitExceededException('Limite de tentativas excedido'));
        }
      } on Exception catch (_) {
        return Failure(Exception('Erro ao enviar código de recuperação'));
      }

      return Failure(
        UserNotFoundException('Erro ao enviar código de recuperação'),
      );
    } on Exception catch (e) {
      return Failure(e);
    }
  }
}
