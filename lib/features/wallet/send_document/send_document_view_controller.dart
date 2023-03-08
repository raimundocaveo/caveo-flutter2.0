import 'package:flutter/src/widgets/framework.dart';

import 'send_document_view.dart';

abstract class SendDocumentProtocol extends SendDocumentViewModelProtocol {
  void Function(String error)? onFailureSendDocument;
}

class SendDocumentViewController extends StatefulWidget {
  final SendDocumentProtocol viewModel;

  const SendDocumentViewController({super.key, required this.viewModel});

  @override
  State<SendDocumentViewController> createState() => _SendDocumentViewControllerState();
}

class _SendDocumentViewControllerState extends State<SendDocumentViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SendDocumentView(viewModel: widget.viewModel);
  }

  void _bind() {}
}
