import 'package:flutter/material.dart';

import '../../banking_factory.dart';
import 'transfer_request_confirmation_view.dart';

abstract class TransferRequestConfirmationProtocol
    extends TransferRequestConfirmationViewModelProtocol {
  void Function()? didTapNext;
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

  void _bind() {
    widget.viewModel.didTapNext = () {
      Navigator.pushNamed(context, BankingFactory.transferRequestResponseRoute);
    };
  }
}
