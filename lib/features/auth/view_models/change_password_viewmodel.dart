import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/logger/logger.dart';
import '../../../../shared/use-cases/redirect_page_usecase.dart';
import '../services/auth_analytics_service.dart';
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

  @override
  void dispose() {
    updatePasswordCommand.removeListener(() {});
    super.dispose();
  }

  AsyncResult<Unit> _updatePassword(UpdatePasswordParams params) async {
    final stopwatch = Stopwatch()..start();
    final email = params.email;
    final password = params.password;
    final session = params.session;
    final otpCode = params.otpCode;

    // Log password update attempt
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
        'Password update failed - empty email',
        metadata: const LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'action': 'password_update',
            'screen': 'change_password_screen',
          },
        ),
      );
      return Failure(Exception('Erro ao buscar o usuário'));
    }

    if (otpCode != null && otpCode.isNotEmpty) {
      LoggerService.debug(
        'Updating password using OTP method',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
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
        'Updating password using session method',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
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
        'Password update failed - no authentication method provided',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'email': email,
            'screen': 'change_password_screen',
            'hasSession': session != null,
            'hasOtpCode': otpCode != null,
          },
        ),
      );
      return Failure(
          Exception('Nenhum método de autenticação fornecido (OTP ou sessão)'));
    }

    final updatedResultData = updatedResult.getOrNull();
    if (updatedResult is Failure || updatedResultData == null) {
      // Track failed password update performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'password_update',
        duration: stopwatch.elapsed,
        success: false,
        email: email,
        additionalData: {
          'screen': 'change_password_screen',
          'method': otpCode != null && otpCode.isNotEmpty ? 'otp' : 'session',
          'error': updatedResult.exceptionOrNull()?.toString(),
        },
      );

      LoggerService.error(
        'Password update failed',
        error: updatedResult.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'email': email,
            'screen': 'change_password_screen',
            'method': otpCode != null && otpCode.isNotEmpty ? 'otp' : 'session',
          },
        ),
      );
      return Failure(updatedResult.exceptionOrNull() as Exception);
    }

    // Track successful password update performance
    AuthAnalyticsService.trackAuthPerformance(
      operation: 'password_update',
      duration: stopwatch.elapsed,
      success: true,
      userId: updatedResultData.id,
      email: email,
      additionalData: {
        'screen': 'change_password_screen',
        'method': otpCode != null && otpCode.isNotEmpty ? 'otp' : 'session',
        'userName': updatedResultData.name,
      },
    );

    // Log successful password update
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

    // Log redirect attempt after password update
    LoggerService.debug(
      'Redirecting user after password update',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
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
    await SessionManager.instance.deleteSessionWithoutRedirect();
    await _authStorage.deleteUser();
  }
}
