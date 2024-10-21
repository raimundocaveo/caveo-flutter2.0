import 'package:flutter/material.dart';

import '../tax_details/tax_details_view_controller.dart';
import 'overdue_taxes_view.dart';

abstract class OverdueTaxesProcol extends OverdueTaxesViewModelProtocol {
  void getDueTaxes();
  void Function(String id)? onTapTax;
}

class OverdueTaxesViewController<ViewModel extends OverdueTaxesProcol> extends StatefulWidget {
  final ViewModel viewModel;

  static const String route = '/overdue_taxes';

  const OverdueTaxesViewController({super.key, required this.viewModel});

  @override
  State<OverdueTaxesViewController> createState() => _OverdueTaxesViewControllerState();
}

class _OverdueTaxesViewControllerState extends State<OverdueTaxesViewController> { 
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getDueTaxes();
  }

  @override
  Widget build(BuildContext context) {    
    return OverdueTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapTax = (id) {
      print('Tapped on tax with id: $id');

      Navigator.pushNamed(context, TaxDetailsViewController.route, arguments: id).then((haveChanged) {
        widget.viewModel.getDueTaxes();
      });
    };
  }
}
