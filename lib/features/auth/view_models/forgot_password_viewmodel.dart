import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../data/repositories/auth_repository.dart';

class ForgotPasswordViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  String email = '';

  bool _isShowSuccessModal = false;
  late final forgotPasswordCommand = Command1(sendInstructions);

  bool get isShowSuccessModal => _isShowSuccessModal;

  void closeModal() {
    _isShowSuccessModal = false;
    notifyListeners();
  }

  ForgotPasswordViewModel(this._authRepository);

  AsyncResult<Unit> sendInstructions(String email) async {
    return await _authRepository.recoveryPasswordRequest(email);
  }
}
