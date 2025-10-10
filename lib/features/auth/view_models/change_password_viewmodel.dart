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

final class UpdatePasswordParams {
  final String email;
  final String password;
  final String? session;
  final String? otpCode;

  UpdatePasswordParams({
    required this.email,
    required this.password,
    this.session,
    this.otpCode,
  });
}

class ChangePasswordViewModel extends ChangeNotifier {
  final _changePassword = ChangePassword();
  final _validation = ChangePasswordValidator();
  final AuthRepository _authRepository;
  final RedirectPageUseCase _redirectPageUseCase;
  final AuthStorage _authStorage;

  late var updatePasswordCommand = Command1(_updatePassword);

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

  bool get isValidHaveUppercase {
    return _validate('mustHaveUppercase');
  }

  bool get isValidHaveLowercase {
    return _validate('mustHaveLowercase');
  }

  ChangePasswordViewModel(
      this._authRepository, this._redirectPageUseCase, this._authStorage) {
    _changePassword.newPassword = '';
    _changePassword.confirmPassword = '';
    _changePassword.otpCode = '';
  }

  void setNewPassword(String password) {
    _changePassword.newPassword = password;
    notifyListeners();
  }

  void setOTPCode(String? otpCode) {
    _changePassword.otpCode = otpCode;
    notifyListeners();
  }

  void setConfirmPassword(String confirmPassword) {
    _changePassword.confirmPassword = confirmPassword;
    notifyListeners();
  }

  void resetCommand() {
    updatePasswordCommand = Command1(_updatePassword);
    notifyListeners();
  }

  @override
  void dispose() {
    updatePasswordCommand.removeListener(() {});
    super.dispose();
  }

  AsyncResult<Unit> _updatePassword(
    UpdatePasswordParams params,
  ) async {
    final email = params.email;
    final password = params.password;
    final session = params.session;
    final otpCode = params.otpCode;

    ResultDart<LoggedUser, Exception>? updatedResult;

    if (email.isEmpty) {
      return Failure(Exception('Erro ao buscar o usuário'));
    }

    // Branch based on the provided parameters
    if (otpCode != null && otpCode.isNotEmpty) {
      // OTP flow - use the OTP code from params
      updatedResult = await _authRepository.updateUserPasswordByAccessToken(
        otpCode: otpCode,
        password: password,
        email: email,
      );
    } else if (session != null && session.isNotEmpty) {
      // Session flow - use the session token
      updatedResult = await _authRepository.updateUserPassword(
        session,
        email,
        password,
      );
    } else {
      return Failure(
          Exception('Nenhum método de autenticação fornecido (OTP ou sessão)'));
    }

    final updatedResultData = updatedResult.getOrNull();

    if (updatedResult is Failure || updatedResultData == null) {
      return Failure(updatedResult.exceptionOrNull() as Exception);
    }

    final loggedUser = LoggedUser(
      id: updatedResultData.id,
      name: updatedResultData.name,
      email: updatedResultData.email,
      token: updatedResultData.token,
      avatar: updatedResultData.avatar,
      resetPassword: false,
      refreshToken: updatedResultData.refreshToken,
    );

    await _redirectPageUseCase.execute(loggedUser);

    return const Success(unit);
  }

  Future<void> logout() async {
    await SessionManager.instance.deleteSessionWithoutRedirect();
    await _authStorage.deleteUser();
  }
}
