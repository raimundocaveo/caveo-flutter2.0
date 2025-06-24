import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/use-cases/redirect_page_usecase.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../support/utils/session_manager.dart';
import '../data/repositories/auth_repository.dart';
import '../domain/dtos/change_password.dart';
import '../domain/validators/chnage_password_validator.dart';
import '../services/auth_storage.dart';

class ChangePasswordViewModel extends ChangeNotifier {
  final _changePassword = ChangePassword();
  final _validation = ChangePasswordValidator();
  final AuthRepository _authRepository;
  final RedirectPageUseCase _redirectPageUseCase;
  final AuthStorage _authStorage;

  late final updatePasswordCommand = Command1(_updatePassword);

  ChangePasswordValidator get validation => _validation;
  ChangePassword get changePasswordModel => _changePassword;

  bool _validate(String code) {
    return !_validation
        .getExceptions(_changePassword)
        .any((element) => element.code == code);
  }

  bool get isValidLessThan8 {
    return _validate('minLength');
  }

  bool get isValidHaveNumber {
    return _validate('mustHaveNumber');
  }

  bool get isValidHaveSpecialCharacter {
    return _validate('mustHaveSpecialCharacter');
  }

  ChangePasswordViewModel(
      this._authRepository, this._redirectPageUseCase, this._authStorage) {
    _changePassword.newPassword = '';
    _changePassword.confirmPassword = '';
  }

  void setNewPassword(String password) {
    _changePassword.newPassword = password;
    notifyListeners();
  }

  void setConfirmPassword(String confirmPassword) {
    _changePassword.confirmPassword = confirmPassword;
    notifyListeners();
  }

  AsyncResult<Unit> _updatePassword(String password) async {
    final storageResult = await _authStorage.getUser();

    final storage = storageResult.getOrNull();

    if (storage is Failure || storage == null) {
      return Failure(Exception('Erro ao buscar o usuário'));
    }

    final updatedResult =
        await _authRepository.updateUserPassword(storage.email, password);

    if (updatedResult is Failure) {
      return Failure(Exception('Falha ao atualizar a senha'));
    }
    final loggedUser = LoggedUser(
      id: storage.id,
      name: storage.name,
      email: storage.email,
      token: storage.token,
      avatar: storage.avatar,
      resetPassword: false,
      refreshToken: storage.refreshToken,
    );

    await _authStorage.saveUser(loggedUser);

    await _redirectPageUseCase.execute(loggedUser);

    return const Success(unit);
  }

  Future<void> logout() async {
    await SessionManager.instance.deleteSessionWithoutRedirect();
    await _authStorage.deleteUser();
  }
}
