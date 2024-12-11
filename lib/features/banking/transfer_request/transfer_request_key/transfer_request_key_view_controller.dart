import 'package:flutter/material.dart';

import '../../banking_factory.dart';
import 'transfer_request_key_view.dart';

abstract class TransferRequestKeyProtocol
    extends TransferRequestKeyViewModelProtocol {
  void Function(String pixKey)? didTapNext;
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

  void _bind() {
    widget.viewModel.didTapNext = (String pixKey) {
      Navigator.pushNamed(context, BankingFactory.transferRequestAmountRoute);
    };
  }
}
