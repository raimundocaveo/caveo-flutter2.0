import 'package:flutter/material.dart';

import '../../../models/invoice.dart';
import '../invoice_factory.dart';
import 'invoice_description_view.dart';

abstract class InvoiceDescriptionProtocol extends InvoiceDescriptionViewModelProtocol {
  void Function(Invoice invoice)? onTapNextStep;
}

class InvoiceDescriptionViewController extends StatefulWidget {
  final InvoiceDescriptionProtocol viewModel;

  const InvoiceDescriptionViewController({super.key, required this.viewModel});

  @override
  State<InvoiceDescriptionViewController> createState() => _InvoiceDescriptionViewControllerState();
}

class _InvoiceDescriptionViewControllerState extends State<InvoiceDescriptionViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceDescriptionView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapNextStep = (invoice) {
      Navigator.pushNamed(context, InvoiceFactory.invoiceDetailsRoute, arguments: invoice);
    };
  }
}
