import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import '../../banking_factory.dart';
import 'transfer_request_confirmation_view.dart';

abstract class TransferRequestConfirmationProtocol extends TransferRequestConfirmationViewModelProtocol {
  void Function()? didTapNext;

  void Function(String description)? showErrorMessage;
  void Function(num totalValue)? onTransferCompleted;
  void Function()? onTwoFaCompleted;
  void Function({ required String pixTransferKey, required String accountKey })? onTwoFaRequested;

  num get inputValue;

  Future<void> confirmTwoFaTransfer(String accountKey, String pixTransferKey, String token);
}

class TransferRequestConfirmationViewController<ViewModel extends TransferRequestConfirmationProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TransferRequestConfirmationViewController({super.key, required this.viewModel});

  @override
  State<TransferRequestConfirmationViewController> createState() => _TransferRequestConfirmationViewControllerState();
}

class _TransferRequestConfirmationViewControllerState extends State<TransferRequestConfirmationViewController> {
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
    return TransferRequestConfirmationView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    widget.viewModel.didTapNext = () {
      context.push(BankingFactory.transferRequestResponseRoute);
    };

    widget.viewModel.setLoadingState(true);
    await widget.viewModel.loadContent();
    widget.viewModel.setLoadingState(false);

    widget.viewModel.onTransferCompleted = (num totalValue) {
      Navigator.pushNamed(
        context,
        BankingFactory.transferRequestResponseRoute,
        arguments: totalValue,
      );
    };

    widget.viewModel.onTwoFaCompleted = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Transferência efetuada',
        message: 'A transferência foi efetuada com sucesso.',
        iconPath: Constants.icSuccessInvoicingPath,
        confirmButtonLabel: 'Continuar',
        onTapConfirmButton: () => widget.viewModel.onTransferCompleted?.call(widget.viewModel.inputValue),
        actionSpacingTop: 16,
        actionSpacingBottom: 16,
      );
    };

    widget.viewModel.onTwoFaRequested = ({ required String pixTransferKey, required String accountKey  }) {
      showOTPBottomSheet(
        title: 'Insira o código de verificação\nde 6 dígitos enviado por E-mail',
        inputLength: 6,
        iconPath: Constants.icMessagePath,
        onComplete: (token) async {
          await widget.viewModel.confirmTwoFaTransfer(accountKey, pixTransferKey, token);

          if (mounted) {
            context.pop();
            widget.viewModel.onTwoFaCompleted?.call();
          }
        },
      );
    };

    widget.viewModel.showErrorMessage = (String description) {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao efetuar transferência',
        iconPath: Constants.icRedClosePath,
        message: description,
        confirmButtonLabel: 'Fechar',
        onTapConfirmButton: context.pop,
        actionSpacingTop: 8,
        height: 400
      );
    };
  }
}
