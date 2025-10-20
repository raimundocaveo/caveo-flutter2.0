
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../use_cases/send_sms_code_use_case.dart';
import 'letsbank_verification_view_controller.dart';

class LetsbankVerificationViewModel extends LetsbankVerificationProtocol {
  String _code = '';
  String? _errorTextCode;
  bool? _isLoading;

  final String enterpriseId;
  final Localization l10n;
  final SendSmsCodeUseCaseProtocol sendSmsCodeUseCase;

  LetsbankVerificationViewModel({
    required this.l10n,
    required this.enterpriseId,
    required this.sendSmsCodeUseCase,
  });

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  String? get errorTextCode => _errorTextCode;

  @override
  void didTapConfirm() {
    if (_isNotAValidForm()) return;

    sendSmsCodeUseCase.execute(
      id: enterpriseId,
      code: _code,
      success: () {
        _changeLoadingStatus(true);
      },
      failure: (error) async{
         await Sentry.captureMessage('Erro ao validar código Letsbank: ${error.description}');
        onFailurePatch?.call(error.description);
      },
    );
  }

  @override
  void finishedCounterdown() {
  }

  @override
  void updateCode(String code) {
    _code = code;
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  String? _validateCode() {
    if (_code.isEmpty) {
      return l10n.taxLetsbankCodeInputTitle;
    }

    if (_code.length != 8) {
      return l10n.taxSizeCodeInputHelper;
    }
  }

  bool _isNotAValidForm() {
    _validateForm();

    final validate = _errorTextCode ?? '';

    return validate.isNotEmpty;
  }

  void _validateForm() {
    _errorTextCode = _validateCode();
    notifyListeners();
  }
}
