import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../wallet_factory.dart';
import 'wallet_view.dart';

abstract class WalletProtocol extends WalletViewModelProtocol {
  void Function()? showLoadingFile;
  void Function()? onTapShareDrive;
  void Function()? onTapAddDocument;
  void Function()? dismissLoadingFile;
  void Function()? onFailureOpenDocument;
  void Function(String error)? onFailureGetDocuments;
  void Function(String error)? onFailureGetTemporaryLink;

  void getDocuments();
}

class WalletViewController<ViewModel extends WalletProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/wallet';

  const WalletViewController({super.key, required this.viewModel});

  @override
  State<WalletViewController> createState() => _WalletViewControllerState();
}

class _WalletViewControllerState extends State<WalletViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getDocuments();
  }

  @override
  Widget build(BuildContext context) {
    return WalletView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureGetDocuments = (error) {
      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.onFailureGetTemporaryLink = (error) {
      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.onTapAddDocument = () {
      Navigator.pushNamed(context, WalletFactory.sendDocumentWalletRoute);
    };

    widget.viewModel.onFailureOpenDocument = () {
      showDefaultDialog(
        content: l10n.errorToOpenDocumentLabel,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.showLoadingFile = () {
      showLoadingDialog();
    };

    widget.viewModel.dismissLoadingFile = () {
      Navigator.pop(context);
    };
  }
}
