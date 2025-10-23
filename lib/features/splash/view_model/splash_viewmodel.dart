import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../shared/models/myself_model.dart';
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
    final result = await _appInformationsRepository.getRequiredVersion();

    if (result.isError()) {
      return Failure(Exception('Erro ao buscar a versão mínima'));
    }

    final minimumVersion = result.getOrNull();

    if (minimumVersion == null) {
      return Failure(Exception('Versão mínima não encontrada'));
    }

    final info = await PackageInfo.fromPlatform();

    return Success(_isValidVersion(minimumVersion, info));
  }

  AsyncResult<LoggedUser> _handleUser() async {
    final storage = await _authStorage.getUser();

    if (storage.isError()) {
      return Failure(Exception('Erro ao buscar o usuário'));
    }

    final user = storage.getOrNull();

    if (user == null) return Failure(Exception('Usuário não autenticado'));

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
      return Failure(Exception('Erro ao salvar o usuário'));
    }

    final saveResult = await _authStorage.saveToken(
      token: loggedUser.token,
      refreshToken: user.refreshToken,
    );

    if (saveResult.isError()) {
      return Failure(Exception('Erro ao redirecionar para a página'));
    }

    return Success(loggedUser);
  }
}
