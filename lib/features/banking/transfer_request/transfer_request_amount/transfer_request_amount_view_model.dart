import 'package:flutter/material.dart';

import 'transfer_request_amount_view_controller.dart';

class TransferRequestAmountViewModel extends TransferRequestAmountProtocol {
  @override
  final TextEditingController textController = TextEditingController();

  String _inputValue = 'R\$ 124,00';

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
  void onPressSuggestedAmount() {
    didTapNext?.call();
  }
}
