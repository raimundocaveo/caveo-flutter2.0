import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import 'wallet_directory_view.dart';

abstract class WalletDirectoryProtocol extends WalletDirectoryViewModelProtocol {
  void Function()? showLoadingFile;
  void Function()? dismissLoadingFile;
  void Function()? onFailureOpenDocument;
  void Function(String error)? onFailureGetDocuments;
  void Function(String error)? onFailureDeleteDocument;
  void Function(String error)? onFailureGetTemporaryLink;
}

class WalletDirectoryViewController extends StatefulWidget {
  final WalletDirectoryProtocol viewModel;

  const WalletDirectoryViewController({super.key, required this.viewModel});

  @override
  State<WalletDirectoryViewController> createState() => _WalletDirectoryViewControllerState();
}

class _WalletDirectoryViewControllerState extends State<WalletDirectoryViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return WalletDirectoryView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.showLoadingFile = () {
      showLoadingDialog();
    };

    widget.viewModel.dismissLoadingFile = () {
      Navigator.pop(context);
    };
  }
}
