import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../data/repositories/get_configs.dart';
import '../data/repositories/save_automatic_transfer_config.dart';
import '../data/repositories/to_be_received.dart';

class AutomaticTransferViewModel extends ChangeNotifier {
  final SaveAutomaticTransferConfig _saveAutomaticTransferConfig;
  final GetAutomaticTransferConfig _getAutomaticTransferConfig;
  final InvoiceToBeReceivedRepository _invoiceToBeReceivedRepository;
  bool _isEnabledAutomaticTransfer = false;

  bool get isEnabledAutomaticTransfer => _isEnabledAutomaticTransfer;

  set isEnabledAutomaticTransfer(bool value) {
    _isEnabledAutomaticTransfer = value;
    notifyListeners();
  }

  late final automaticTransferCommand = Command1(
    _updateAutomaticTransferConfig,
  );

  late final invoicesToReceiveCommand = Command0(
    _fetchInvoicesToBeReceived,
  );

  AutomaticTransferViewModel({
    required SaveAutomaticTransferConfig saveAutomaticTransferConfig,
    required GetAutomaticTransferConfig getAutomaticTransferConfig,
    required InvoiceToBeReceivedRepository invoiceToBeReceivedRepository,
  })  : _saveAutomaticTransferConfig = saveAutomaticTransferConfig,
        _getAutomaticTransferConfig = getAutomaticTransferConfig,
        _invoiceToBeReceivedRepository = invoiceToBeReceivedRepository;

  AsyncResult<Unit> _updateAutomaticTransferConfig(bool isEnabled) async {
    await Future.delayed(const Duration(seconds: 1));
    return await _saveAutomaticTransferConfig.update(
      isEnabled: isEnabled,
    );
  }

  AsyncResult<bool> loadAutomaticTransferConfig() async {
    final result = await _getAutomaticTransferConfig.execute().fold(
      (data) => data,
      (error) {
        return false;
      },
    );

    _isEnabledAutomaticTransfer = result;

    return Success(result);
  }

  AsyncResult<Unit> _fetchInvoicesToBeReceived() async {
    return await _invoiceToBeReceivedRepository.fetchInvoicesToBeReceived();
  }
}
