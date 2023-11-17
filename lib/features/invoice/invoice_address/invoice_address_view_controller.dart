import 'package:flutter/material.dart';

import '../../../models/invoice.dart';
import '../invoice_factory.dart';
import 'invoice_address_view.dart';

abstract class InvoiceAddressProtocol extends InvoiceAddressViewModelProtocol {
  void Function(Invoice invoice)? onFailureInvoiceAddress;
  void Function(Invoice invoice)? onTapNextStep;

  void loadContent();
}

class InvoiceAddressViewController extends StatefulWidget {
  final InvoiceAddressProtocol viewModel;

  const InvoiceAddressViewController({super.key, required this.viewModel});

  @override
  State<InvoiceAddressViewController> createState() => _InvoiceAddressViewControllerState();
}

class _InvoiceAddressViewControllerState extends State<InvoiceAddressViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadContent();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return InvoiceAddressView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureInvoiceAddress = (invoice) {
      Navigator.pushReplacementNamed(context, InvoiceFactory.invoiceAddressSearchRoute, arguments: invoice);
    };

    widget.viewModel.onTapNextStep = (invoice) {
      Navigator.pushNamed(context, InvoiceFactory.serviceListingRoute, arguments: invoice);
    };
  }
}
