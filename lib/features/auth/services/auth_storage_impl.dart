import 'package:result_dart/result_dart.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../shared/services/logger/logger.dart';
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
      LoggerService.debug(
        'Attempting to get user from storage',
        metadata: const LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          additionalData: {
            'action': 'get_user',
          },
        ),
      );

      await _sessionManager.verifySession();

      final result = _sessionManager.user;

      if (result == null) {
        LoggerService.warn(
          'User not found in storage',
          metadata: const LoggerMetadata(
            resource: 'AUTHENTICATION_STORAGE',
            additionalData: {
              'action': 'get_user',
              'result_status': 'user_not_found',
            },
          ),
        );
        return Failure(Exception('User not found'));
      }

      if ((result.userId?.isEmpty ?? true) ||
          (result.name?.isEmpty ?? true) ||
          (result.email?.isEmpty ?? true) ||
          result.token.isEmpty ||
          (result.crm?.isEmpty ?? true) ||
          (result.avatar?.isEmpty ?? true)) {
        LoggerService.error(
          'Incomplete user data in storage',
          metadata: LoggerMetadata(
            resource: 'AUTHENTICATION_STORAGE',
            additionalData: {
              'action': 'get_user',
              'result_status': 'incomplete_data',
              'hasUserId': result.userId?.isNotEmpty ?? false,
              'hasName': result.name?.isNotEmpty ?? false,
              'hasEmail': result.email?.isNotEmpty ?? false,
              'hasToken': result.token.isNotEmpty,
              'hasCrm': result.crm?.isNotEmpty ?? false,
              'hasAvatar': result.avatar?.isNotEmpty ?? false,
            },
          ),
        );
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

      LoggerService.info(
        'User retrieved successfully from storage',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          userId: user.id,
          additionalData: {
            'action': 'get_user',
            'result_status': 'success',
            'email': user.email,
            'userName': user.name,
          },
        ),
      );

      return Success(user);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao obter usuário do armazenamento',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          additionalData: {
            'action': 'get_user',
            'result_status': 'error',
          },
        ),
      );
      return Failure(Exception('Error getting user'));
    }
  }

  @override
  AsyncResult<LoggedUser> saveUser(LoggedUser user) async {
    try {
      LoggerService.debug(
        'Tentando salvar usuário no armazenamento',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          userId: user.id,
          additionalData: {
            'action': 'save_user',
            'email': user.email,
            'userName': user.name,
          },
        ),
      );

      final userMap = user.toJson();

      for (final entry in userMap.entries) {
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

      LoggerService.info(
        'Usuário salvo com sucesso no armazenamento',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          userId: user.id,
          additionalData: {
            'action': 'save_user',
            'result_status': 'success',
            'email': user.email,
            'userName': user.name,
          },
        ),
      );

      return Success(user);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao salvar usuário no armazenamento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          userId: user.id,
          additionalData: {
            'action': 'save_user',
            'result_status': 'error',
            'email': user.email,
          },
        ),
      );
      return Failure(Exception('Error saving user'));
    }
  }

  @override
  AsyncResult<Unit> deleteUser() async {
    try {
      LoggerService.debug(
        'Tentando deletar usuário do armazenamento',
        metadata: const LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          additionalData: {
            'action': 'delete_user',
          },
        ),
      );

      await _storageService.deleteSecureValue(key: 'token');
      await _storageService.deleteSecureValue(key: 'refreshToken');
      await _storageService.deleteSecureValue(key: 'id');
      await _storageService.deleteSecureValue(key: 'name');
      await _storageService.deleteSecureValue(key: 'email');
      await _storageService.deleteSecureValue(key: 'crm');
      await _storageService.deleteSecureValue(key: 'avatar');
      await _storageService.deleteSecureValue(key: 'resetPassword');

      LoggerService.info(
        'Usuário deletado com sucesso do armazenamento',
        metadata: const LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          additionalData: {
            'action': 'delete_user',
            'result_status': 'success',
          },
        ),
      );

      return const Success(unit);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao deletar usuário do armazenamento',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'AUTHENTICATION_STORAGE',
          additionalData: {
            'action': 'delete_user',
            'result_status': 'error',
          },
        ),
      );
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
