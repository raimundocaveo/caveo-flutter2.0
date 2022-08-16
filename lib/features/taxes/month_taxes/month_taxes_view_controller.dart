import 'package:flutter/material.dart';

import 'month_taxes_view.dart';

abstract class MonthTaxesProtocol extends MonthTaxesViewModelProtocol {}

class MonthTaxesViewController<ViewModel extends MonthTaxesProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/month_taxes';

  const MonthTaxesViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<MonthTaxesViewController> createState() => _MonthTaxesViewControllerState();
}

class _MonthTaxesViewControllerState extends State<MonthTaxesViewController> {
  @override
  Widget build(BuildContext context) {
    return MonthTaxesView(viewModel: widget.viewModel);
  }
}
