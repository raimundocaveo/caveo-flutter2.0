import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/logger/logger.dart';
import '../../../../shared/services/rum/rum_metrics_service.dart';
import '../data/repositories/auth_repository.dart';
import '../services/auth_analytics_service.dart';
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

    // Track email input
    RUMMetricsService.trackFeatureUsage(
      feature: 'forgot_password_email',
      action: 'email_typed',
      additionalData: {
        'email_length': email.length,
        'has_at_symbol': email.contains('@'),
        'is_valid_format': email.isNotEmpty && email.contains('@'),
      },
    );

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
      // Track failed forgot password performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'forgot_password',
        duration: stopwatch.elapsed,
        success: false,
        email: email,
        additionalData: {
          'screen': 'forgot_password_screen',
          'error': response.exceptionOrNull()?.toString(),
        },
      );

      // Log forgot password failure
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

    // Track successful forgot password performance
    AuthAnalyticsService.trackAuthPerformance(
      operation: 'forgot_password',
      duration: stopwatch.elapsed,
      success: true,
      email: email,
      additionalData: {
        'screen': 'forgot_password_screen',
        'hasResponse': _resetPasswordResponse != null,
      },
    );

    // Log successful forgot password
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
