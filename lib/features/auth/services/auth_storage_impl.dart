import 'package:result_dart/result_dart.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../shared/services/logger/logger.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/utils/session_manager.dart';
import '../domain/validators/user_session_validator.dart';
import 'auth_storage.dart';

class AuthStorageImpl implements AuthStorage {
  final StorageService _storageService;
  final SessionManagerProtocol _sessionManager;
  AuthStorageImpl(this._storageService, this._sessionManager);

  @override
  AsyncResult<LoggedUser> getUser() async {
    try {
      LoggerService.debug(
        'Tentando obter usuário do armazenamento',
        metadata: const LoggerMetadata(
          resource: 'AuthStorageImpl',
          additionalData: {'action': 'get_user'},
        ),
      );

      await _sessionManager.verifySession();

      final result = _sessionManager.user;

      if (result == null) {
        LoggerService.warn(
          'Usuário não encontrado no armazenamento',
          metadata: const LoggerMetadata(
            resource: 'AuthStorageImpl',
            additionalData: {'action': 'get_user'},
          ),
        );
        return Failure(Exception('Usuário não encontrado'));
      }

      // Validate user session data using Lucid validator
      final validator = UserSessionValidator();
      final validationResult = validator.validate(result);

      if (!validationResult.isValid) {
        LoggerService.error(
          'Dados incompletos do usuário no armazenamento',
          metadata: LoggerMetadata(
            resource: 'AuthStorageImpl',
            additionalData: {'action': 'get_user'},
            response: {
              'validation_errors': validationResult.exceptions
                  .map((e) => '${e.key}: ${e.message}')
                  .toList(),
            },
          ),
        );
        return Failure(Exception(
            'Dados incompletos do usuário: ${validationResult.exceptions.map((e) => e.message).join(', ')}'));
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
        'Usuário recuperado com sucesso do armazenamento',
        metadata: LoggerMetadata(
          resource: 'AuthStorageImpl',
          userId: user.id,
          additionalData: {'action': 'get_user'},
          response: {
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
          resource: 'AuthStorageImpl',
          additionalData: {'action': 'get_user'},
        ),
      );
      return Failure(Exception('Erro ao obter usuário'));
    }
  }

  @override
  AsyncResult<LoggedUser> saveUser(LoggedUser user) async {
    try {
      LoggerService.debug(
        'Tentando salvar usuário no armazenamento',
        metadata: LoggerMetadata(
          resource: 'AuthStorageImpl',
          userId: user.id,
          additionalData: {
            'action': 'save_user',
          },
          request: {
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

      LoggerService.info(
        'Usuário salvo com sucesso no armazenamento',
        metadata: LoggerMetadata(
          resource: 'AuthStorageImpl',
          userId: user.id,
          request: {
            'email': user.email,
            'userName': user.name,
          },
          additionalData: {
            'action': 'save_user',
          },
        ),
      );

      return Success(user);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao salvar usuário no armazenamento',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AuthStorageImpl',
          userId: user.id,
          request: {
            'email': user.email,
            'userName': user.name,
          },
          additionalData: {
            'action': 'save_user',
          },
        ),
      );
      return Failure(Exception('Erro ao salvar usuário'));
    }
  }

  @override
  AsyncResult<Unit> deleteUser() async {
    try {
      LoggerService.debug(
        'Tentando deletar usuário do armazenamento',
        metadata: const LoggerMetadata(
          resource: 'AuthStorageImpl',
          additionalData: {'action': 'delete_user'},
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
          resource: 'AuthStorageImpl',
          additionalData: {'action': 'delete_user'},
        ),
      );

      return const Success(unit);
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao deletar usuário do armazenamento',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'AuthStorageImpl',
          request: {'action': 'delete_user'},
        ),
      );
      return Failure(Exception('Erro ao deletar usuário'));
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
      return Failure(Exception('Erro ao salvar token'));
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
      return Failure(Exception('Erro ao obter tokens'));
    }
  }
}
