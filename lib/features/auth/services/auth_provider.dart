import 'package:result_dart/result_dart.dart';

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

abstract class AuthProvider {
  AsyncResult<AuthProviderResponse> authenticate({
    required String email,
    required String password,
  });
  AsyncResult<AuthProviderResponse> refreshToken({
    required String refreshToken,
  });
}
