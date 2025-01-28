import 'package:flutter/material.dart';

import '../../../shared/caveo_app.dart';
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
  State<ListTaxesViewController> createState() => _ListTaxesViewControllerState();
}

class _ListTaxesViewControllerState extends State<ListTaxesViewController> with WidgetsBindingObserver, RouteAware {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bind();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Reload content when the app comes back to the foreground
      widget.viewModel.loadData();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    widget.viewModel.loadData();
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
