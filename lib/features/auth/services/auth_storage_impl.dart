import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../models/user_session.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/utils/session_manager.dart';
import 'auth_storage.dart';

class AuthStorageImpl implements AuthStorage {
  final StorageService _storageService;
  final SessionManagerProtocol _sessionManager;
  AuthStorageImpl(this._storageService, this._sessionManager);

  @override
  AsyncResult<LoggedUser> getUser() async {
    try {
      await _sessionManager.verifySession();

      final result = _sessionManager.user;

      if (result == null) {
        return Failure(Exception('User not found'));
      }

      if (result.userId == null ||
          result.name == null ||
          result.email == null ||
          result.token == null ||
          result.crm == null ||
          result.avatar == null) {
        return Failure(Exception('Incomplete user data'));
      }

      final user = LoggedUser(
        id: result.userId!,
        name: result.name!,
        email: result.email!,
        token: result.token,
        crm: result.crm!,
        avatar: result.avatar!,
        resetPassword: result.resetPassword,
        refreshToken: result.refreshToken,
      );

      return Success(user);
    } on Exception {
      return Failure(Exception('Error getting user'));
    }
  }

  @override
  AsyncResult<LoggedUser> saveUser(LoggedUser user) async {
    try {
      final userMap = user.toJson();

      for (final entry in userMap.entries) {
        debugPrint('Saving entry: $entry');
        await _storageService.setSecureValue(
            key: entry.key, value: entry.value.toString());
      }

      // await _sessionManager.saveSession(UserSession.fromMap({
      //   'crm': userMap['crm'],
      //   'name': userMap['name'],
      //   'avatar': userMap['avatar'],
      //   'email': userMap['email'],
      //   'token': userMap['token'],
      //   'refreshToken': userMap['refreshToken'],
      //   'id': userMap['id'].toString(),
      //   'resetPassword': userMap['resetPassword']
      // }));

      return Success(user);
    } on Exception {
      return Failure(Exception('Error saving user'));
    }
  }

  @override
  AsyncResult<Unit> deleteUser() async {
    try {
      await _storageService.deleteSecureValue(key: 'token');
      await _storageService.deleteSecureValue(key: 'refreshToken');
      await _storageService.deleteSecureValue(key: 'id');
      await _storageService.deleteSecureValue(key: 'name');
      await _storageService.deleteSecureValue(key: 'email');
      await _storageService.deleteSecureValue(key: 'crm');
      await _storageService.deleteSecureValue(key: 'avatar');
      await _storageService.deleteSecureValue(key: 'resetPassword');
      return const Success(unit);
    } on Exception {
      return Failure(Exception('Error deleting user'));
    }
  }

  @override
  AsyncResult<Unit> saveToken({
    required String? token,
    required String? refreshToken,
  }) async {
    try {
      await _storageService.setSecureValue(key: 'token', value: token);
      debugPrint('savedrefreshToken: $refreshToken');
      await _storageService.setSecureValue(
        key: 'refreshToken',
        value: refreshToken,
      );
      return const Success(unit);
    } on Exception {
      return Failure(Exception('Error saving token'));
    }
  }

  @override
  AsyncResult<TokenPair> getTokens() async {
    try {
      final accessToken = await _storageService.getSecureValue(key: 'token');
      final refreshToken =
          await _storageService.getSecureValue(key: 'refreshToken');

      return Success(
        TokenPair(
          token: accessToken,
          refreshToken: refreshToken,
        ),
      );
    } on Exception {
      return Failure(Exception('Error getting tokens'));
    }
  }
}
