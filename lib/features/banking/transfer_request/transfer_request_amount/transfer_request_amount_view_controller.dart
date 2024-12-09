import 'package:flutter/material.dart';

import '../../banking_factory.dart';
import 'transfer_request_amount_view.dart';

abstract class TransferRequestAmountProtocol
    extends TransferRequestAmountViewModelProtocol {
  void Function()? didTapNext;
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
    return TransferRequestAmountView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.didTapNext = () {
      Navigator.pushNamed(
          context, BankingFactory.transferRequestConfirmationRoute);
    };
  }
}
