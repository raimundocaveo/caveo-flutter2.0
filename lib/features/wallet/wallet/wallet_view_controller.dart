import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../models/document_arguments.dart';
import '../models/wallet_directory_arguments.dart';
import '../models/wallet_document.dart';
import '../wallet_factory.dart';
import 'wallet_view.dart';

abstract class WalletProtocol extends WalletViewModelProtocol {
  void Function()? showLoadingFile;
  void Function()? onTapShareDrive;
  void Function()? dismissLoadingFile;
  void Function()? onFailureOpenDocument;
  void Function()? exclusionNotAllowed;
  void Function(String error)? onFailureGetDocuments;
  void Function(String error)? onFailureDeleteDocument;
  void Function(String error)? onFailureGetTemporaryLink;
  void Function(WalletDocument document)? onTapDeleteDocument;
  void Function(DocumentArguments documentArguments)? onTapAddDocument;
  void Function(List<WalletDocument> documents)? onTapStatements;
  void Function(List<WalletDocument> documents)? onTapPayslip;

  void deleteDocument();
  void getDocuments();
  void includeNewDocument(WalletDocument document);
}

class WalletViewController<ViewModel extends WalletProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/wallet';

  const WalletViewController({super.key, required this.viewModel});

  @override
  State<WalletViewController> createState() => _WalletViewControllerState();
}

class _WalletViewControllerState extends State<WalletViewController>
    with WidgetsBindingObserver {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bind();
    widget.viewModel.getDocuments();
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
    return WalletView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureGetDocuments = (error) {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertOpsTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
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

    widget.viewModel.onTapStatements = (documents) {
      final arguments = WalletDirectoryArguments(
        pageTitle: l10n.walletStatementLabel,
        documents: documents,
      );

      Navigator.pushNamed(
        context,
        WalletFactory.walletDirectoryRoute,
        arguments: arguments,
      );
    };

    widget.viewModel.onTapPayslip = (documents) {
      final arguments = WalletDirectoryArguments(
        pageTitle: l10n.walletSendDocumentsPayslipLabel,
        documents: documents,
      );

      Navigator.pushNamed(
        context,
        WalletFactory.walletDirectoryRoute,
        arguments: arguments,
      );
    };

    widget.viewModel.onTapAddDocument = (documentArguments) {
      Navigator.pushNamed(
        context,
        WalletFactory.sendDocumentWalletRoute,
        arguments: documentArguments,
      ).then((document) {
        if (document != null) {
          widget.viewModel.includeNewDocument(document as WalletDocument);
        }
      });
    };

    widget.viewModel.onTapDeleteDocument = (document) {
      showDefaultBottomSheet(
        context: context,
        hasDeleteButton: true,
        title: l10n.deleteFileLabel,
        message: l10n.deleteFileMessage,
        iconPath: Constants.icRedClosePath,
        onTapConfirmButton: () => _confirm(),
        onTapCancelButton: () => Navigator.pop(context),
      );
    };

    widget.viewModel.exclusionNotAllowed = () {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertOpsTitle,
        iconPath: Constants.icRedClosePath,
        message: l10n.walletViewExclusionDocumentLabel,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureOpenDocument = () {
      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: l10n.errorToOpenDocumentLabel,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.showLoadingFile = () {
      showLoadingDialog();
    };

    widget.viewModel.dismissLoadingFile = () {
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    };
  }

  void _confirm() {
    widget.viewModel.deleteDocument();
    Navigator.pop(context);
  }
}
