import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../data/repositories/save_automatic_transfer_config.dart';

class AutomaticTransferViewModel extends ChangeNotifier {
  final SaveAutomaticTransferConfig _saveAutomaticTransferConfig;
  bool _isEnabledAutomaticTransfer = false;

  bool get isEnabledAutomaticTransfer => _isEnabledAutomaticTransfer;

  set isEnabledAutomaticTransfer(bool value) {
    _isEnabledAutomaticTransfer = value;
    notifyListeners();
  }

  late final automaticTransferCommand = Command1(
    _updateAutomaticTransferConfig,
  );

  AutomaticTransferViewModel({
    required SaveAutomaticTransferConfig saveAutomaticTransferConfig,
  }) : _saveAutomaticTransferConfig = saveAutomaticTransferConfig;

  AsyncResult<Unit> _updateAutomaticTransferConfig(bool isEnabled) async {
    await Future.delayed(const Duration(seconds: 1));
    return await _saveAutomaticTransferConfig.update(
      isEnabled: isEnabled,
    );
  }
}
