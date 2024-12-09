import 'transfer_request_key_view_controller.dart';

class TransferRequestKeyViewModel extends TransferRequestKeyProtocol {
  String _inputValue = '';
  bool _isButtonDisabled = true;

  @override
  String get inputValue => _inputValue;

  @override
  bool get isButtonDisabled => _isButtonDisabled;

  @override
  void updateInputValue(String value) {
    _inputValue = value;
    _isButtonDisabled = value.isEmpty;
    notifyListeners();
  }

  @override
  void onTapNext() {
    didTapNext?.call();
  }
}
