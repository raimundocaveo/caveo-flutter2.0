import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../data/repositories/save_automatic_transfer_config.dart';

class AutomaticTransferViewModel {
  final SaveAutomaticTransferConfig _saveAutomaticTransferConfig;

  late final automaticTransferCommand = Command1(
    _updateAutomaticTransferConfig,
  );

  AutomaticTransferViewModel({
    required SaveAutomaticTransferConfig saveAutomaticTransferConfig,
  }) : _saveAutomaticTransferConfig = saveAutomaticTransferConfig;

  AsyncResult<Unit> _updateAutomaticTransferConfig(bool isEnabled) {
    return _saveAutomaticTransferConfig.update(
      isEnabled: isEnabled,
    );
  }
}
