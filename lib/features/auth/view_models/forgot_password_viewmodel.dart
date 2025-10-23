import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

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

  AsyncResult<Unit> sendInstructions(String email) async {
    final response = await _authRepository.recoveryPasswordRequest(email);

    if (response.isError()) {
      return Failure(response.exceptionOrNull()!);
    }

    _resetPasswordResponse = response.getOrNull();

    return const Success(unit);
  }
}
