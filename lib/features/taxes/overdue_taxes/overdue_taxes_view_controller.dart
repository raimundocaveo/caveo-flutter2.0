import 'package:flutter/material.dart';

import 'overdue_taxes_view.dart';

abstract class OverdueTaxesProcol extends OverdueTaxesViewModelProtocol {
  void getDueTaxes();
}

class OverdueTaxesViewController<ViewModel extends OverdueTaxesProcol> extends StatefulWidget {
  final ViewModel viewModel;

  static const String route = '/overdue_taxes';

  const OverdueTaxesViewController({super.key, required this.viewModel});

  @override
  State<OverdueTaxesViewController> createState() => _OverdueTaxesViewControllerState();
}

class _OverdueTaxesViewControllerState extends State<OverdueTaxesViewController> {  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getDueTaxes();
  }

  @override
  Widget build(BuildContext context) {    
    return OverdueTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {}
}
