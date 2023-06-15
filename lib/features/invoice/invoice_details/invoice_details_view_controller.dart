import 'package:flutter/material.dart';

import 'invoice_details_view.dart';

abstract class InvoiceDetailsProtocol extends InvoiceDetailsViewModelProtocol {}

class InvoiceDetailsViewController extends StatefulWidget {
  final InvoiceDetailsProtocol viewModel;

  const InvoiceDetailsViewController({super.key, required this.viewModel});

  @override
  State<InvoiceDetailsViewController> createState() => _InvoiceDetailsViewControllerState();
}

class _InvoiceDetailsViewControllerState extends State<InvoiceDetailsViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceDetailsView(viewModel: widget.viewModel);
  }

  void _bind() {}
}
