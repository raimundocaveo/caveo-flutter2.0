import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';
import 'package:result_dart/src/types.dart';

import 'auth_provider.dart';

final class _CognitoHeaders {
  static const String contentType = 'application/x-amz-json-1.1';
  static const String target = 'AWSCognitoIdentityProviderService.InitiateAuth';
  static const String userAgent = 'aws-amplify/0.1.x js';

  static Map<String, String> get headers => {
        'Content-Type': contentType,
        'X-Amz-Target': target,
        'X-Amz-User-Agent': userAgent,
      };
}

class CognitoAuthenticationResult {
  final String? AccessToken;
  final String? ExpiresIn;
  final String? IdToken;
  final String? RefreshToken;
  final String? TokenType;

  const CognitoAuthenticationResult({
    required this.AccessToken,
    required this.ExpiresIn,
    required this.IdToken,
    required this.RefreshToken,
    required this.TokenType,
  });

  factory CognitoAuthenticationResult.fromJson(Map<String, dynamic> json) {
    return CognitoAuthenticationResult(
      AccessToken: json['AccessToken'],
      ExpiresIn: json['ExpiresIn']?.toString(),
      IdToken: json['IdToken'],
      RefreshToken: json['RefreshToken'],
      TokenType: json['TokenType'],
    );
  }
}

class CognitoResponse {
  CognitoAuthenticationResult? CognitoauthenticationResult;
  CognitoResponse({
    required this.CognitoauthenticationResult,
  });

  factory CognitoResponse.fromJson(Map<String, dynamic> json) {
    return CognitoResponse(
      CognitoauthenticationResult: CognitoAuthenticationResult.fromJson(
        json['AuthenticationResult'],
      ),
    );
  }
}

final class AuthProviderCognito implements AuthProvider {
  final Dio dio;
  final String _url = 'https://cognito-idp.us-east-1.amazonaws.com/';

  AuthProviderCognito({
    required this.dio,
  });

  @override
  AsyncResult<AuthProviderResponse> authenticate({
    required String email,
    required String password,
  }) async {
    final data = {
      'AuthFlow': 'USER_PASSWORD_AUTH',
      'ClientId': '1nqkehivamfntd42se16qnhl3n',
      'AuthParameters': {
        'USERNAME': email,
        'PASSWORD': password,
      }
    };

    try {
      final response = await dio.post(
        _url,
        data: json.encode(data),
        options: Options(
          headers: _CognitoHeaders.headers,
        ),
      );

      final cognitoResponse =
          CognitoResponse.fromJson(jsonDecode(response.data));
      final authResponse = AuthProviderResponse(
        accessToken: cognitoResponse.CognitoauthenticationResult?.AccessToken,
        idToken: cognitoResponse.CognitoauthenticationResult?.IdToken,
        refreshToken: cognitoResponse.CognitoauthenticationResult?.RefreshToken,
        expiresIn: int.tryParse(
            cognitoResponse.CognitoauthenticationResult?.ExpiresIn ?? ''),
        tokenType: cognitoResponse.CognitoauthenticationResult?.TokenType,
      );

      return Success(authResponse);
    } on Exception catch (e) {
      return Failure(e);
    }
  }

  @override
  AsyncResult<AuthProviderResponse> refreshToken(
      {required String refreshToken}) {
    // TODO: implement refreshToken
    throw UnimplementedError();
  }
}
