import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/logger/logger.dart';
import '../../../../shared/use-cases/redirect_page_usecase.dart';
import '../../../domain/entities/user.entity.dart';
import '../../../models/user_session.dart';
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

  bool _hasTypedConfirmPassword = false;

  ChangePasswordValidator get validation => _validation;
  ChangePassword get changePasswordModel => _changePassword;
  bool get hasTypedConfirmPassword => _hasTypedConfirmPassword;

  ChangePasswordViewModel(
      this._authRepository, this._redirectPageUseCase, this._authStorage) {
    _changePassword.newPassword = '';
    _changePassword.confirmPassword = '';
    _changePassword.otpCode = '';
  }

  bool get isValidLessThan8 => !_validation
      .getExceptions(_changePassword)
      .any((e) => e.code == 'minLength');
  bool get isValidHaveNumber => !_validation
      .getExceptions(_changePassword)
      .any((e) => e.code == 'mustHaveNumber');
  bool get isValidHaveSpecialCharacter => !_validation
      .getExceptions(_changePassword)
      .any((e) => e.code == 'mustHaveSpecialCharacter');
  bool get isValidHaveUppercase => !_validation
      .getExceptions(_changePassword)
      .any((e) => e.code == 'mustHaveUppercase');
  bool get isValidHaveLowercase => !_validation
      .getExceptions(_changePassword)
      .any((e) => e.code == 'mustHaveLowercase');

  bool get isValidConfirmPassword {
    if (!_hasTypedConfirmPassword) return true;
    return !_validation
        .getExceptions(_changePassword)
        .any((e) => e.code == 'confirmPasswordMismatch');
  }

  void setNewPassword(String password) {
    _changePassword.newPassword = password;
    notifyListeners();
  }

  void setConfirmPassword(String confirmPassword) {
    _changePassword.confirmPassword = confirmPassword;

    if (!_hasTypedConfirmPassword && confirmPassword.isNotEmpty) {
      _hasTypedConfirmPassword = true;
    }

    notifyListeners();
  }

  void setOTPCode(String? otpCode) {
    _changePassword.otpCode = otpCode;
    notifyListeners();
  }

  void resetCommand() {
    updatePasswordCommand = Command1(_updatePassword);
    _hasTypedConfirmPassword = false;
    notifyListeners();
  }

  void clearWithoutNotify() {
    _changePassword.newPassword = '';
    _changePassword.confirmPassword = '';
    _changePassword.otpCode = null;
    _hasTypedConfirmPassword = false;
  }

  @override
  void dispose() {
    updatePasswordCommand.removeListener(() {});
    super.dispose();
  }

  AsyncResult<Unit> _updatePassword(UpdatePasswordParams params) async {
    final email = params.email;
    final password = params.password;
    final session = params.session;
    final otpCode = params.otpCode;

    LoggerService.logUserAction(
      action: 'password_update_attempt',
      screen: 'change_password_screen',
      additionalData: {
        'email': email,
        'hasSession': session != null && session.isNotEmpty,
        'hasOtpCode': otpCode != null && otpCode.isNotEmpty,
        'method': otpCode != null && otpCode.isNotEmpty ? 'otp' : 'session',
      },
    );

    ResultDart<LoggedUser, Exception>? updatedResult;

    if (email.isEmpty) {
      LoggerService.error(
        'Erro ao atualizar senha - email vazio',
        metadata: const LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          additionalData: {
            'action': 'password_update',
            'screen': 'change_password_screen',
          },
        ),
      );

      return Failure(Exception('Erro ao atualizar senha - email vazio.'));
    }

    if (otpCode != null && otpCode.isNotEmpty) {
      LoggerService.debug(
        'Atualizando senha usando método OTP',
        metadata: LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          additionalData: {
            'email': email,
            'method': 'otp',
            'screen': 'change_password_screen',
          },
        ),
      );
      updatedResult = await _authRepository.updateUserPasswordByAccessToken(
        otpCode: otpCode,
        password: password,
        email: email,
      );
    } else if (session != null && session.isNotEmpty) {
      LoggerService.debug(
        'Atualizando senha usando método de sessão',
        metadata: LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          additionalData: {
            'email': email,
            'method': 'session',
            'screen': 'change_password_screen',
          },
        ),
      );
      updatedResult = await _authRepository.updateUserPassword(
        session,
        email,
        password,
      );
    } else {
      LoggerService.error(
        'Erro ao atualizar senha - nenhum método de autenticação fornecido',
        metadata: LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          additionalData: {
            'email': email,
            'screen': 'change_password_screen',
            'hasSession': session != null,
            'hasOtpCode': otpCode != null,
          },
        ),
      );
      return Failure(Exception(
          'Erro ao atualizar senha - nenhum método de autenticação fornecido (OTP ou sessão).'));
    }

    final updatedResultData = updatedResult.getOrNull();
    if (updatedResult is Failure || updatedResultData == null) {
      LoggerService.error(
        'Erro ao atualizar senha',
        error: updatedResult.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          additionalData: {
            'email': email,
            'screen': 'change_password_screen',
            'method': otpCode != null && otpCode.isNotEmpty ? 'otp' : 'session',
          },
        ),
      );
      return Failure(updatedResult.exceptionOrNull() as Exception);
    }

    LoggerService.logUserAction(
      action: 'password_update_success',
      screen: 'change_password_screen',
      userId: updatedResultData.id,
      additionalData: {
        'email': email,
        'method': otpCode != null && otpCode.isNotEmpty ? 'otp' : 'session',
      },
    );

    final loggedUser = LoggedUser(
      id: updatedResultData.id,
      name: updatedResultData.name,
      email: updatedResultData.email,
      token: updatedResultData.token,
      avatar: updatedResultData.avatar,
      resetPassword: false,
      refreshToken: updatedResultData.refreshToken,
    );

    // Save user session before redirecting
    final saveUserResult = await _authStorage.saveUser(loggedUser);
    
    if (saveUserResult.isError()) {
      LoggerService.error(
        'Erro ao salvar usuário após atualização de senha',
        error: saveUserResult.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          userId: updatedResultData.id,
          additionalData: {
            'email': email,
            'screen': 'change_password_screen',
          },
        ),
      );
      return Failure(Exception('Erro ao salvar sessão do usuário'));
    }

    // Save session to SessionManager
    await SessionManager.instance.saveSession(
      UserSession.fromMap({
        'id': loggedUser.id,
        'userId': loggedUser.id,
        'name': loggedUser.name,
        'email': loggedUser.email,
        'token': loggedUser.token,
        'avatar': loggedUser.avatar,
        'crm': loggedUser.crm,
        'resetPassword': false,
        'refreshToken': loggedUser.refreshToken,
      }),
    );

    LoggerService.debug(
      'Redirecionando usuário após atualização de senha',
      metadata: LoggerMetadata(
        resource: 'ChangePasswordViewModel',
        userId: updatedResultData.id,
        additionalData: {
          'email': email,
          'screen': 'change_password_screen',
        },
      ),
    );

    await _redirectPageUseCase.execute(loggedUser);

    return const Success(unit);
  }

  Future<void> logout() async {
    try {
      // Ensure complete cleanup of all session data
      await SessionManager.instance.deleteSessionWithoutRedirect();
      await _authStorage.deleteUser();
      
      // Clear tokens explicitly
      await _authStorage.saveToken(token: null, refreshToken: null);
      
      LoggerService.debug(
        'Logout realizado no ChangePasswordViewModel',
        metadata: const LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          additionalData: {'action': 'logout'},
        ),
      );
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao fazer logout no ChangePasswordViewModel',
        error: e,
        metadata: const LoggerMetadata(
          resource: 'ChangePasswordViewModel',
          additionalData: {'action': 'logout'},
        ),
      );
      // Force clear even on error
      await SessionManager.instance.deleteSessionWithoutRedirect();
    }
  }
}
