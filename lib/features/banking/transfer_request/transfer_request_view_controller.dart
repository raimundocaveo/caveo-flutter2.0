import 'package:flutter/material.dart';

import 'transfer_request_view.dart';

abstract class TransferRequestProtocol
    extends TransferRequestViewModelProtocol {}

class TransferRequestViewController<ViewModel extends TransferRequestProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const TransferRequestViewController({super.key, required this.viewModel});

  @override
  State<TransferRequestViewController> createState() =>
      _TransferRequestViewControllerState();
}

class _TransferRequestViewControllerState
    extends State<TransferRequestViewController> {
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
    return TransferRequestView(viewModel: widget.viewModel);
  }

  void _bind() {}
}
