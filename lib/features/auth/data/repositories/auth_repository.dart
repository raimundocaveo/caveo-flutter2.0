import 'dart:async';

import 'package:result_dart/result_dart.dart';

import '../../../../domain/entities/user.entity.dart';
import '../../domain/dtos/credentials.dart';
import '../../services/auth_provider_cognito.dart';

abstract interface class AuthRepository {
  AsyncResult<LoggedUser> login(Credentials credentials);
  AsyncResult<Unit> logout();
  AsyncResult<LoggedUser> getUser();
  AsyncResult<ResetPasswordResponse> recoveryPasswordRequest(String email);
  Stream<User> userObserver();
  AsyncResult<LoggedUser> updateUserPassword(
    String session,
    String email,
    String password,
  );
  AsyncResult<LoggedUser> updateUserPasswordByAccessToken({
    required String otpCode,
    required String password,
    required String email,
  });
  void dispose();
}
