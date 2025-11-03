import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'wallet_directory_view.dart';

abstract class WalletDirectoryProtocol
    extends WalletDirectoryViewModelProtocol {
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
  State<WalletDirectoryViewController> createState() =>
      _WalletDirectoryViewControllerState();
}

class _WalletDirectoryViewControllerState
    extends State<WalletDirectoryViewController>
    with WidgetsBindingObserver {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bind();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      _closeLoadingDialogIfOpen();
    }
  }

  void _closeLoadingDialogIfOpen() {
    if (!mounted) return;

    final navigator = Navigator.of(context);

    if (navigator.canPop()) {
      navigator.pop();
    }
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
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    };

    widget.viewModel.onFailureOpenDocument = () {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertOpsTitle,
        iconPath: Constants.icRedClosePath,
        message: l10n.alertTryAgainLaterTitle,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureGetTemporaryLink = (error) {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureDeleteDocument = (error) {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onTapDeleteDocument = () {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        context: context,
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
