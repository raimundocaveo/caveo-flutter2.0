import 'package:flutter/widgets.dart';

import 'list_taxes_view.dart';

abstract class ListTaxesProtocol extends ListTaxesViewModelProtocol {}

class ListTaxesViewController<ViewModel extends ListTaxesProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ListTaxesViewController({super.key, required this.viewModel});

  @override
  State<ListTaxesViewController> createState() => _ListTaxesViewControllerState();
}

class _ListTaxesViewControllerState extends State<ListTaxesViewController> {

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ListTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {}
}