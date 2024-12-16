import 'package:flutter/material.dart';

import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import '../../banking_factory.dart';
import 'transfer_request_key_view.dart';

abstract class TransferRequestKeyProtocol
    extends TransferRequestKeyViewModelProtocol {
  void Function(String pixKey, String documentNumber)? didTapNext;
  void setLoadingState(bool isLoading);
  void Function(String description)? showErrorMessage;
}

class TransferRequestKeyViewController<
    ViewModel extends TransferRequestKeyProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TransferRequestKeyViewController({super.key, required this.viewModel});

  @override
  State<TransferRequestKeyViewController> createState() =>
      _TransferRequestKeyViewControllerState();
}

class _TransferRequestKeyViewControllerState
    extends State<TransferRequestKeyViewController> {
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
    return TransferRequestKeyView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    widget.viewModel.didTapNext = (String pixKey, String documentNumber) async {
      await Navigator.pushNamed(
        context,
        BankingFactory.transferRequestAmountRoute,
        arguments: {
          'pixKey': pixKey,
          'documentNumber': documentNumber,
        },
      );
    };

    widget.viewModel.setLoadingState(true);
    await widget.viewModel.loadContent();
    widget.viewModel.setLoadingState(false);

    widget.viewModel.showErrorMessage = (String description) {
      showDefaultBottomSheet(
          title: 'Erro ao validar chave PIX',
          iconPath: Constants.icRedClosePath,
          message: description,
          cancelButtonLabel: 'Fechar',
          onTapCancelButton: Navigator.of(context).pop,
          height: 350);
    };
  }
}
