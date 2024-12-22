import 'package:flutter/material.dart';

import '../../../shared/caveo_app.dart';
import '../../taxes/year_taxes/year_taxes_view_controller.dart';
import '../banking_factory.dart';
import 'list_taxes_view.dart';

abstract class ListTaxesProtocol extends ListTaxesViewModelProtocol {
  void Function()? onTapTaxes;
  void Function(int taxId)? onTapTax;

  void Function(DateTime month)? onTapMonthSelector;
  void loadContent();
  void updateMonth(DateTime month);
}

class ListTaxesViewController<ViewModel extends ListTaxesProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const ListTaxesViewController({super.key, required this.viewModel});

  @override
  State<ListTaxesViewController> createState() =>
      _ListTaxesViewControllerState();
}

class _ListTaxesViewControllerState extends State<ListTaxesViewController>
    with WidgetsBindingObserver, RouteAware {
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
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.viewModel.loadContent();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return ListTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapTaxes = () {
      Navigator.pushNamed(context, BankingFactory.payTaxesRoute);
    };

    widget.viewModel.onTapTax = (int taxId) {
      Navigator.pushNamed(
        context,
        BankingFactory.taxDetailRoute,
        arguments: {'taxId': taxId.toString()},
      );
    };

    widget.viewModel.loadContent();

    widget.viewModel.onTapMonthSelector = (DateTime month) {
      Navigator.pushNamed(context, YearTaxesViewController.route,
              arguments: month)
          .then((month) {
        if (month != null) widget.viewModel.updateMonth(month as DateTime);
      });
    };
  }
}
