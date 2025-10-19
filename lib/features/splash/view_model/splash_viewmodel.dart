import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/services/logger/logger.dart';
import '../../../shared/use-cases/redirect_page_usecase.dart';
import '../../app_informations/data/model/required_version_response.dart';
import '../../app_informations/data/repositories/app_informations_repository.dart';
import '../../auth/services/auth_storage.dart';
import '../../user/services/user_storage.dart';

class SplashViewModel {
  final AuthStorage _authStorage;
  final RedirectPageUseCase redirectPageUseCase;
  final UserStorage _userStorage;
  final AppInformationsRepository _appInformationsRepository;

  SplashViewModel(
    this._authStorage,
    this.redirectPageUseCase,
    this._userStorage,
    this._appInformationsRepository,
  );

  late final isAuthenticatedUserCommand = Command0(_handleUser);
  late final isForceUpdateCommand = Command0(_handleForceUpdate);

  AsyncResult<Myself> get myself async => await _userStorage.getMySelfData();

  String _currentVersion(String actualVersion) {
    if (kDebugMode) return actualVersion.split('-').first;

    return actualVersion;
  }

  bool _isValidVersion(
      RequiredVersionResponse minimumVersion, PackageInfo currentVersion) {
    final actualVersion = _currentVersion(currentVersion.version);
    final minVersion = minimumVersion.versionNumber;

    final actualParts = actualVersion.split('.').map(int.parse).toList();
    final minParts = minVersion.split('.').map(int.parse).toList();

    while (actualParts.length < 3) {
      actualParts.add(0);
    }

    while (minParts.length < 3) {
      minParts.add(0);
    }

    for (var i = 0; i < 3; i++) {
      if (actualParts[i] > minParts[i]) return true;
      if (actualParts[i] < minParts[i]) return false;
    }

    return true;
  }

  AsyncResult<bool> _handleForceUpdate() async {
    LoggerService.debug(
      'Iniciando verificação de atualização forçada',
      metadata: const LoggerMetadata(
        resource: 'SplashViewModel',
        request: {'action': 'force_update_check'},
      ),
    );

    final result = await _appInformationsRepository.getRequiredVersion();

    if (result.isError()) {
      LoggerService.error(
        'Erro ao buscar versão mínima necessária',
        error: result.exceptionOrNull(),
        metadata: const LoggerMetadata(
          resource: 'SplashViewModel',
          request: {'action': 'force_update_check'},
          response: {'result_status': 'error'},
        ),
      );
      return Failure(Exception('Erro ao buscar a versão mínima'));
    }

    final minimumVersion = result.getOrNull();

    if (minimumVersion == null) {
      LoggerService.error(
        'Versão mínima não encontrada na resposta',
        metadata: const LoggerMetadata(
          resource: 'SplashViewModel',
          request: {'action': 'force_update_check'},
          response: {'result_status': 'version_not_found'},
        ),
      );
      return Failure(Exception('Versão mínima não encontrada'));
    }

    final info = await PackageInfo.fromPlatform();
    final isValid = _isValidVersion(minimumVersion, info);

    LoggerService.info(
      'Verificação de versão concluída',
      metadata: LoggerMetadata(
        resource: 'SplashViewModel',
        request: {
          'action': 'force_update_check',
          'current_version': info.version,
          'minimum_version': minimumVersion.versionNumber,
        },
        response: {
          'result_status': 'success',
          'is_valid_version': isValid,
        },
      ),
    );

    return Success(isValid);
  }

  AsyncResult<LoggedUser> _handleUser() async {
    LoggerService.debug(
      'Iniciando verificação de usuário autenticado',
      metadata: const LoggerMetadata(
        resource: 'SplashViewModel',
        request: {'action': 'user_authentication_check'},
      ),
    );

    final storage = await _authStorage.getUser();

    if (storage.isError()) {
      LoggerService.error(
        'Erro ao buscar usuário do armazenamento',
        error: storage.exceptionOrNull(),
        metadata: const LoggerMetadata(
          resource: 'SplashViewModel',
          request: {'action': 'user_authentication_check'},
          response: {'result_status': 'storage_error'},
        ),
      );
      return Failure(Exception('Erro ao buscar o usuário'));
    }

    final user = storage.getOrNull();

    if (user == null) {
      LoggerService.warn(
        'Usuário não encontrado no armazenamento',
        metadata: const LoggerMetadata(
          resource: 'SplashViewModel',
          request: {'action': 'user_authentication_check'},
          response: {'result_status': 'user_not_found'},
        ),
      );
      return Failure(Exception('Usuário não autenticado'));
    }

    LoggerService.debug(
      'Usuário encontrado, processando dados',
      metadata: LoggerMetadata(
        resource: 'SplashViewModel',
        userId: user.id,
        request: {
          'action': 'user_authentication_check',
          'user_email': user.email,
          'user_name': user.name,
        },
        response: {'result_status': 'user_found'},
      ),
    );

    final loggedUser = LoggedUser(
      id: user.id,
      name: user.name,
      email: user.email,
      avatar: user.avatar,
      crm: user.crm,
      token: user.token,
      resetPassword: user.resetPassword,
      refreshToken: user.refreshToken,
    );

    final savedUserResult = await _authStorage.saveUser(loggedUser);

    if (savedUserResult.isError()) {
      LoggerService.error(
        'Erro ao salvar usuário no armazenamento',
        error: savedUserResult.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'SplashViewModel',
          userId: user.id,
          request: {
            'action': 'user_authentication_check',
            'user_email': user.email,
          },
          response: {'result_status': 'save_user_error'},
        ),
      );
      return Failure(Exception('Erro ao salvar o usuário'));
    }

    final saveResult = await _authStorage.saveToken(
      token: loggedUser.token,
      refreshToken: user.refreshToken,
    );

    if (saveResult.isError()) {
      LoggerService.error(
        'Erro ao salvar tokens do usuário',
        error: saveResult.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'SplashViewModel',
          userId: user.id,
          request: {
            'action': 'user_authentication_check',
            'user_email': user.email,
          },
          response: {'result_status': 'save_token_error'},
        ),
      );
      return Failure(Exception('Erro ao redirecionar para a página'));
    }

    LoggerService.info(
      'Usuário autenticado com sucesso',
      metadata: LoggerMetadata(
        resource: 'SplashViewModel',
        userId: user.id,
        request: {
          'action': 'user_authentication_check',
          'user_email': user.email,
          'user_name': user.name,
        },
        response: {
          'result_status': 'success',
          'has_avatar': user.avatar.isNotEmpty,
          'crm': user.crm,
          'reset_password': user.resetPassword,
        },
      ),
    );

    return Success(loggedUser);
  }
}
