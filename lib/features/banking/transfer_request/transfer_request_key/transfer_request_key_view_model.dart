import '../../models/transfer_keys.dart';
import 'transfer_request_key_view_controller.dart';

class TransferRequestKeyViewModel extends TransferRequestKeyProtocol {
  TransferKeyType? _selectedKeyType;
  bool _isButtonDisabled = true;
  String _inputValue = '';

  @override
  String get selectedKeyType => _selectedKeyType?.label ?? '';

  @override
  bool get isButtonDisabled => _isButtonDisabled;

  @override
  String get inputValue => _inputValue;

  @override
  void updateSelectedKeyType(TransferKeyType keyType) {
    _selectedKeyType = TransferKeyType.values.firstWhere(
      (type) => type.label == keyType.label,
      orElse: () => throw ArgumentError('Invalid key type: ${keyType.label}'),
    );
    _isButtonDisabled = _selectedKeyType == null;
    _inputValue = '';
    notifyListeners();
  }

  @override
  void onTapNext() {
    String pixKey;

    if (_selectedKeyType != null) {
      pixKey = selectedKeyType;
    } else {
      pixKey = inputValue;
    }

    didTapNext?.call(pixKey);
  }

  @override
  void updateInputValue(String value) {
    _inputValue = value;
    _selectedKeyType = null;
    _isButtonDisabled = value.isEmpty;
    notifyListeners();
  }
}
