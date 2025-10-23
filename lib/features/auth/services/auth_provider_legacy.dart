import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../api/setup/api_provider.dart' as api;
import '../../../../api/setup/endpoint.dart';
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
        return Failure(response);
      }

      dynamic responseData;

      if (response is Map<String, dynamic>) {
        responseData = response;
      } else {
        responseData = response.data;
      }

      if (responseData == null) {
        return Failure(Exception('Authentication failed - no data received'));
      }

      if (responseData['user']?['resetPassword'] == true) {
        
        final temporaryPassword = responseData['user']?['temporaryPassword'] ?? 
                                 responseData['temporaryPassword'] ?? 
                                 responseData['tempPassword'] ?? '';
        
        
        return Failure(
          ChangePasswordException(
            'Change password required',
            temporaryPassword, 
          ),
        );
      }

      if (responseData['error'] != null) {
        return Failure(
          InvalidCredentialsException('E-mail ou senha inválidos'),
        );
      }

      final userData = responseData['user'];

      if (userData == null) {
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
