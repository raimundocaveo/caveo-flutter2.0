import 'package:flutter/material.dart';

import '../../taxes/year_taxes/year_taxes_view_controller.dart';
import '../banking_factory.dart';
import 'list_taxes_view.dart';

abstract class ListTaxesProtocol extends ListTaxesViewModelProtocol {
  void Function(DateTime month)? onTapMonthSelector;
  void Function(int taxId)? onTapTax;
  void updateMonth(DateTime month);
}

class ListTaxesViewController<ViewModel extends ListTaxesProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ListTaxesViewController({super.key, required this.viewModel});

  @override
  State<ListTaxesViewController> createState() =>
      _ListTaxesViewControllerState();
}

class _ListTaxesViewControllerState extends State<ListTaxesViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListTaxesView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    await widget.viewModel.loadData();

    widget.viewModel.onTapMonthSelector = (DateTime month) async {
      final selectedMonth = await Navigator.pushNamed(context, YearTaxesViewController.route, arguments: month);

      if (selectedMonth == null) {
        return;
      } 
    
      widget.viewModel.updateMonth(selectedMonth as DateTime);
    };
    
    widget.viewModel.onTapTax = (int taxId) {
      Navigator.pushNamed(
        context,
        BankingFactory.taxDetailRoute,
        arguments: {'taxId': taxId.toString()},
      );
    };
  }
}
