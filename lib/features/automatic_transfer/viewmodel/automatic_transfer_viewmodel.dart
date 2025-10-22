import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../data/repositories/repository.dart';
import '../ui/model/invoice_to_receive.dart';

class AutomaticTransferViewModel extends ChangeNotifier {
  final SaveAutomaticTransferConfigRepository _saveAutomaticTransferConfig;
  final GetAutomaticTransferConfigRepository _getAutomaticTransferConfig;
  final InvoiceToBeReceivedRepository _invoiceToBeReceivedRepository;
  bool _isEnabledAutomaticTransfer = false;
  List<InvoiceToReceiveUiModel> invoicesToReceive = [];

  bool get isEnabledAutomaticTransfer => _isEnabledAutomaticTransfer;

  RemoteConfigProviderProtocol get remoteConfigProvider =>
      RemoteConfigProvider.instance;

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
    required SaveAutomaticTransferConfigRepository saveAutomaticTransferConfig,
    required GetAutomaticTransferConfigRepository getAutomaticTransferConfig,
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
    final response =
        await _invoiceToBeReceivedRepository.fetchInvoicesToBeReceived();

    invoicesToReceive = response.fold(
      (data) => data.map(InvoiceToReceiveUiModel.fromDto).toList(),
      (error) => [],
    );

    notifyListeners();
    return const Success(unit);
  }

  bool isEnabledAutomaticTransferFeature() {
    return remoteConfigProvider.getBoolean(
      RemoteConfigValues.automaticTransfer.valueKey,
    );
  }
}
