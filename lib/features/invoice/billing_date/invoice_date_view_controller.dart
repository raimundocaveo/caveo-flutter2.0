import 'package:flutter/material.dart';

import 'invoice_date_view.dart';

abstract class InvoiceDateProtocol extends InvoiceDateViewModelProtocol {}

class InvoiceDateViewController<ViewModel extends InvoiceDateProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/invoice';

  const InvoiceDateViewController({Key key, this.viewModel}) : super(key: key);

  @override
  State<InvoiceDateViewController> createState() => _InvoiceDateViewControllerState();
}

class _InvoiceDateViewControllerState extends State<InvoiceDateViewController> {
  @override
  Widget build(BuildContext context) {
    return InvoiceDateView(viewModel: widget.viewModel);
  }
}
