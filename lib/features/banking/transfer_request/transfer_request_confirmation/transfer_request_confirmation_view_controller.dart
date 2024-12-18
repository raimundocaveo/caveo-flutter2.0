import 'package:flutter/material.dart';

import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import '../../banking_factory.dart';
import 'transfer_request_confirmation_view.dart';

abstract class TransferRequestConfirmationProtocol
    extends TransferRequestConfirmationViewModelProtocol {
  void Function()? didTapNext;

  void Function(num totalValue)? onTransferCompleted;
  void Function()? onTwoFaCompleted;
  void Function(String accountKey, String pixTransferKey)? onTwoFaRequested;

  num get inputValue;

  Future<void> confirmTwoFaTaxes(
      String accountKey, String pixTransferKey, String token);
}

class TransferRequestConfirmationViewController<
        ViewModel extends TransferRequestConfirmationProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const TransferRequestConfirmationViewController(
      {super.key, required this.viewModel});

  @override
  State<TransferRequestConfirmationViewController> createState() =>
      _TransferRequestConfirmationViewControllerState();
}

class _TransferRequestConfirmationViewControllerState
    extends State<TransferRequestConfirmationViewController> {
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
      Navigator.pushNamed(context, BankingFactory.transferRequestResponseRoute);
    };

    widget.viewModel.setLoadingState(true);
    await widget.viewModel.loadContent();
    widget.viewModel.setLoadingState(false);

    widget.viewModel.onTwoFaRequested =
        (String accountKey, String pixTransferKey) {
      showOTPBottomSheet(
        title:
            'Insira o código de verificação\nde 6 dígitos enviado por E-mail',
        inputLength: 6,
        iconPath: Constants.icMessagePath,
        onComplete: (token) async {
          await widget.viewModel
              .confirmTwoFaTaxes(accountKey, pixTransferKey, token);

          if (mounted) {
            Navigator.pop(context);
            widget.viewModel.onTwoFaCompleted?.call();
          }
        },
      );
    };

    widget.viewModel.onTransferCompleted = (num totalValue) {
      // navigate till sucess
      Navigator.pushNamed(
        context,
        BankingFactory.transferRequestResponseRoute,
        arguments: totalValue,
      );
    };

    widget.viewModel.onTwoFaCompleted = () {
      showDefaultBottomSheet(
        title: 'Transferência efetuada',
        message: 'A transferência foi efetuada com sucesso.',
        iconPath: Constants.icSuccessInvoicingPath,
        confirmButtonLabel: 'Continuar',
        onTapConfirmButton: () => widget.viewModel.onTransferCompleted
            ?.call(widget.viewModel.inputValue),
        actionSpacingTop: 16,
        actionSpacingBottom: 16,
      );
    };
  }
}
