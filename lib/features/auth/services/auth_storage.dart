import 'package:result_dart/result_dart.dart';

import '../../../domain/entities/user.entity.dart';

abstract interface class AuthStorage {
  AsyncResult<LoggedUser> getUser();
  AsyncResult<TokenPair> getTokens();
  AsyncResult<LoggedUser> saveUser(LoggedUser user);
  AsyncResult<Unit> deleteUser();
  AsyncResult<Unit> saveToken({
    required String? token,
    required String? refreshToken,
  });
}
