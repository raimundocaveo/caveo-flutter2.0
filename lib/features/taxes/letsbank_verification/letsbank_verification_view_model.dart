import '../use_cases/send_sms_code_use_case.dart';
import 'letsbank_verification_view_controller.dart';

class LetsbankVerificationViewModel extends LetsbankVerificationProtocol {
  String _code = '';
  String? _errorTextCode;
  bool? _isLoading;

  final String idTax;
  final SendSmsCodeUseCaseProtocol sendSmsCodeUseCase;

  LetsbankVerificationViewModel({required this.idTax, required this.sendSmsCodeUseCase});

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  void didTapConfirm() {
    if (_isNotAValidForm) return;

    sendSmsCodeUseCase.execute(
      id: idTax,
      code: _code,
      success: (_) {
        _changeLoadingStatus(true);
        onTapConfirm?.call();
      },
      failure: (_) {},
    );
  }

  @override
  void updateCode(String code) {
    _code = code;
  }

  @override
  String? get errorTextCode => _errorTextCode;

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _validateForm() {
    _errorTextCode = _validateCode;

    notifyListeners();
  }

  String? get _validateCode {
    if (_code.isEmpty) {
      return 'Insira o código';
    }

    if (_code.length != 8) {
      return 'Seu código deve possuir 8 caracteres';
    }
  }

  bool get _isNotAValidForm {
    _validateForm();

    final validates = [
      _errorTextCode ?? '',
    ];

    return validates.join().isNotEmpty;
  }
}
