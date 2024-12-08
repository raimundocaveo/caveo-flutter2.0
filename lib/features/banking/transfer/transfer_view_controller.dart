import 'package:flutter/material.dart';

import 'transfer_view.dart';

abstract class TransferProtocol extends TransferViewModelProtocol {}

class TransferViewController<ViewModel extends TransferProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const TransferViewController({super.key, required this.viewModel});

  @override
  State<TransferViewController> createState() => _TransferViewControllerState();
}

class _TransferViewControllerState extends State<TransferViewController> {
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
    return TransferView(viewModel: widget.viewModel);
  }

  void _bind() {}
}
