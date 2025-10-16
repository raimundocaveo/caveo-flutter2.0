import 'package:result_dart/result_dart.dart';

final class ChangePasswordException implements Exception {
  final String message;
  final String? session;

  ChangePasswordException(this.message, this.session);
}

final class InvalidCredentialsException implements Exception {
  final String message;

  InvalidCredentialsException(this.message);
}

final class PasswordResetRequiredException implements Exception {
  final String message;

  PasswordResetRequiredException(this.message);
}

final class UserNotFoundException implements Exception {
  final String message;

  UserNotFoundException(this.message);
}

final class LimitExceededException implements Exception {
  final String message;

  LimitExceededException(this.message);
}

final class NotAuthorizedException implements Exception {
  final String message;

  NotAuthorizedException(this.message);
}

final class ExpiredCodeException implements Exception {
  final String message;

  ExpiredCodeException(this.message);
}

final class CodeMismatchException implements Exception {
  final String message;

  CodeMismatchException(this.message);
}

class AuthProviderResponse {
  final String? accessToken;
  final String? idToken;
  final String? refreshToken;
  final String? tokenType;
  final int? expiresIn;

  AuthProviderResponse({
    this.accessToken,
    this.idToken,
    this.refreshToken,
    this.tokenType,
    this.expiresIn,
  });

  factory AuthProviderResponse.fromJson(Map<String, dynamic> json) {
    return AuthProviderResponse(
      accessToken: json['AccessToken'],
      idToken: json['IdToken'],
      refreshToken: json['RefreshToken'],
      tokenType: json['TokenType'],
      expiresIn: json['ExpiresIn']?.toInt(),
    );
  }
}

class InitiateAuthResponse {
  final String? challengeName;
  final String? session;

  InitiateAuthResponse({
    required this.challengeName,
    required this.session,
  });

  factory InitiateAuthResponse.fromJson(Map<String, dynamic> json) {
    return InitiateAuthResponse(
      challengeName: json['ChallengeName'],
      session: json['Session'],
    );
  }
}

abstract class AuthProvider {
  AsyncResult<AuthProviderResponse> initiateAuth({
    required String email,
    required String password,
  });
  AsyncResult<AuthProviderResponse> respondToAuthChallenge({
    required String email,
    required String password,
    required String session,
  });

  AsyncResult<AuthProviderResponse> refreshToken({
    required String refreshToken,
  });

  AsyncResult<AuthProviderResponse> confirmForgotPassword({
    required String otpCode,
    required String newPassword,
    required String email,
  });

  AsyncResult<Unit> forgotPassword({
    required String email,
  });
}
