import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'wallet_directory_view.dart';

abstract class WalletDirectoryProtocol extends WalletDirectoryViewModelProtocol {
  void Function()? showLoadingFile;
  void Function()? dismissLoadingFile;
  void Function()? onTapDeleteDocument;
  void Function()? onFailureOpenDocument;
  void Function(String error)? onFailureDeleteDocument;
  void Function(String error)? onFailureGetTemporaryLink;

  void deleteDocument();
}

class WalletDirectoryViewController extends StatefulWidget {
  final WalletDirectoryProtocol viewModel;

  const WalletDirectoryViewController({super.key, required this.viewModel});

  @override
  State<WalletDirectoryViewController> createState() => _WalletDirectoryViewControllerState();
}

class _WalletDirectoryViewControllerState extends State<WalletDirectoryViewController> {
  final l10n = Localize.instance.l10n;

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

    widget.viewModel.onFailureOpenDocument = () {
      showDefaultDialog(
        content: l10n.alertTryAgainLaterTitle,
        headTitle: l10n.alertAttentionTitle,
      );
    };

    widget.viewModel.onFailureGetTemporaryLink = (error) {
      showDefaultDialog(
        content: error,
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };

    widget.viewModel.onFailureDeleteDocument = (error) {
      showDefaultDialog(
        content: error,
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };

    widget.viewModel.onTapDeleteDocument = () {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        hasDeleteButton: true,
        title: l10n.deleteFileLabel,
        message: l10n.deleteFileMessage,
        iconPath: Constants.icRedClosePath,
        onTapConfirmButton: () {
          widget.viewModel.deleteDocument();
          Navigator.pop(context);
        },
        onTapCancelButton: () => Navigator.pop(context),
      );
    };
  }
}
