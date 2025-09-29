import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import '../../banking_factory.dart';
import 'transfer_request_amount_view.dart';

abstract class TransferRequestAmountProtocol
    extends TransferRequestAmountViewModelProtocol {
  void Function(num inputValue, String? pixKey, String documentNumber)?
      didTapNext;
  void setLoadingState(bool isLoading);

  void Function()? showBalanceError;
  void Function(String errorMessage)? showErrorMessage;
}

class TransferRequestAmountViewController<
    ViewModel extends TransferRequestAmountProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TransferRequestAmountViewController(
      {super.key, required this.viewModel});

  @override
  State<TransferRequestAmountViewController> createState() =>
      _TransferRequestAmountViewControllerState();
}

class _TransferRequestAmountViewControllerState
    extends State<TransferRequestAmountViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return TransferRequestAmountView(
      viewModel: widget.viewModel,
      handleUpdateConfig: Command1(widget.viewModel.handleUpdateConfig),
    );
  }

  Future<void> _bind() async {
    widget.viewModel.didTapNext =
        (num inputValue, String? pixKey, String documentNumber) async {
      if (pixKey == null) {
        await Navigator.pushNamed(
          context,
          BankingFactory.transferRequestKeyRoute,
          arguments: {
            'amount': inputValue,
            'pixKey': pixKey,
            'documentNumber': documentNumber,
          },
        );
        return;
      }

      await Navigator.pushNamed(
        context,
        BankingFactory.transferRequestConfirmationRoute,
        arguments: {
          'amount': inputValue,
          'pixKey': pixKey,
          'documentNumber': documentNumber,
        },
      );
    };

    widget.viewModel.setLoadingState(true);
    await widget.viewModel.loadContent();
    widget.viewModel.setLoadingState(false);

    widget.viewModel.showBalanceError = () {
      showDefaultBottomSheet(
        title: 'Erro ao realizar transferência',
        iconPath: Constants.icRedClosePath,
        message: 'Saldo insuficiente para a transferência.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.showErrorMessage = (String errorMessage) {
      showDefaultBottomSheet(
        title: 'Erro ao efetuar transferência',
        iconPath: Constants.icRedClosePath,
        message: errorMessage,
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };
  }
}
