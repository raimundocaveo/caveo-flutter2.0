import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../home/home_factory.dart';
import '../../banking_factory.dart';
import 'transfer_request_response_view.dart';

abstract class TransferRequestResponseProtocol
    extends TransferRequestResponseViewModelProtocol {
  void Function()? didTapNext;
  void Function()? didTapViewInvoices;

  void loadContent();
}

class TransferRequestResponseViewController<
    ViewModel extends TransferRequestResponseProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TransferRequestResponseViewController(
      {super.key, required this.viewModel});

  @override
  State<TransferRequestResponseViewController> createState() =>
      _TransferRequestResponseViewControllerState();
}

class _TransferRequestResponseViewControllerState
    extends State<TransferRequestResponseViewController> {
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
    return TransferRequestResponseView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.loadContent();

    widget.viewModel.didTapNext = () async {
      await Navigator.of(context).pushNamedAndRemoveUntil(
        HomeFactory.route,
        (route) => false, 
      );
    };

    widget.viewModel.didTapViewInvoices = () {
      context.push(BankingFactory.listTaxesRoute);
    };
  }
}
