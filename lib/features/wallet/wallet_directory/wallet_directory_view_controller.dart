import 'package:flutter/material.dart';

import 'wallet_directory_view.dart';

abstract class WalletDirectoryProtocol extends WalletDirectoryViewModelProtocol {}

class WalletDirectoryViewController extends StatefulWidget {
  final WalletDirectoryProtocol viewModel;

  const WalletDirectoryViewController({super.key, required this.viewModel});

  @override
  State<WalletDirectoryViewController> createState() => _WalletDirectoryViewControllerState();
}

class _WalletDirectoryViewControllerState extends State<WalletDirectoryViewController> {
  @override
  Widget build(BuildContext context) {
    return WalletDirectoryView(viewModel: widget.viewModel);
  }
}
