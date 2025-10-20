import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/logger/logger.dart';
import '../data/repositories/auth_repository.dart';
import '../services/auth_provider_cognito.dart';

class ForgotPasswordViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  String email = '';

  bool _isShowSuccessModal = false;
  ResetPasswordResponse? _resetPasswordResponse;
  late final forgotPasswordCommand = Command1(sendInstructions);

  bool get isShowSuccessModal => _isShowSuccessModal;
  ResetPasswordResponse? get resetPasswordResponse => _resetPasswordResponse;

  void closeModal() {
    _isShowSuccessModal = false;
    notifyListeners();
  }

  ForgotPasswordViewModel(this._authRepository);

  void setEmail(String newEmail) {
    email = newEmail;
    notifyListeners();
  }

  AsyncResult<Unit> sendInstructions(String email) async {
    final stopwatch = Stopwatch()..start();

    // Log forgot password attempt
    LoggerService.logUserAction(
      action: 'forgot_password_attempt',
      screen: 'forgot_password_screen',
      additionalData: {
        'email': email,
      },
    );

    final response = await _authRepository.recoveryPasswordRequest(email);

    if (response.isError()) {
      LoggerService.logUserAction(
        action: 'forgot_password_failed',
        screen: 'forgot_password_screen',
        additionalData: {
          'email': email,
          'error': response.exceptionOrNull()?.toString(),
        },
      );
      return Failure(response.exceptionOrNull()!);
    }

    _resetPasswordResponse = response.getOrNull();

    LoggerService.logUserAction(
      action: 'forgot_password_success',
      screen: 'forgot_password_screen',
      additionalData: {
        'email': email,
        'hasResponse': _resetPasswordResponse != null,
      },
    );

    return const Success(unit);
  }
}
