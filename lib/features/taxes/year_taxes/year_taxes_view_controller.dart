import 'package:flutter/material.dart';

import 'year_taxes_view.dart';

abstract class YearTaxesProtocol extends YearTaxesViewModelProtocol {
  void Function(DateTime) onTapMonth;
  void Function(String error) onFailureGetTaxesByYear;

  void getTaxesByYear();
}

class YearTaxesViewController<ViewModel extends YearTaxesProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/year_taxes';

  const YearTaxesViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<YearTaxesViewController> createState() => _YearTaxesViewControllerState();
}

class _YearTaxesViewControllerState extends State<YearTaxesViewController> {
  @override
  void initState() {
    _bind();
    widget.viewModel.getTaxesByYear();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return YearTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapMonth = (month) {
      Navigator.pop<DateTime>(context, month);
    };

    widget.viewModel.onFailureGetTaxesByYear = (error) {};
  }
}
