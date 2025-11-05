import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/components/toast.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../../onboarding/form/form_view_controller.dart';
import '../models/wallet_document.dart';
import 'send_document_view.dart';

abstract class SendDocumentProtocol extends SendDocumentViewModelProtocol {
  void Function()? onTapPop;
  void Function()? onTapSelectFile;
  void Function()? onTapDeleteClient;
  void Function(WalletDocument)? onTapPreviousStep;
  void Function(String error)? onFailureSendDocument;
  void Function(String message)? onSuccessAddDocument;

  void selectFileSource(FileSource source);
}

class SendDocumentViewController extends StatefulWidget {
  final SendDocumentProtocol viewModel;

  const SendDocumentViewController({super.key, required this.viewModel});

  @override
  State<SendDocumentViewController> createState() => _SendDocumentViewControllerState();
}

class _SendDocumentViewControllerState extends State<SendDocumentViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SendDocumentView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureSendDocument = (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts().alertMessage(message: error),
      );
    };

    widget.viewModel.onSuccessAddDocument = (message) {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: message),
      );
    };

    widget.viewModel.onTapPreviousStep = (document) {
      context.pop(document);
    };

    widget.viewModel.onTapPop = () {
      context.pop();
    };

    widget.viewModel.onTapSelectFile = () {
      showSourceFileDialog(onTapSource: (FileSource source) {
        widget.viewModel.selectFileSource(source);
      });
    };
  }
}
