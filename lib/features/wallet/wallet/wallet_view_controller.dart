import 'package:flutter/material.dart';

import 'wallet_view.dart';

abstract class WalletProtocol extends WalletViewModelProtocol {}

class WalletViewController<ViewModel extends WalletProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  static const String route = '/wallet';

  const WalletViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<WalletViewController> createState() => _WalletViewControllerState();
}

class _WalletViewControllerState extends State<WalletViewController> {
  @override
  Widget build(BuildContext context) {
    return WalletView(viewModel: widget.viewModel);
  }
}
