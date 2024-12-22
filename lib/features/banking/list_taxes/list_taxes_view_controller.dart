import 'package:flutter/material.dart';

import '../../../shared/caveo_app.dart';
import 'list_taxes_view.dart';

abstract class ListTaxesProtocol extends ListTaxesViewModelProtocol {}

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
      widget.viewModel.loadData();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {}

  @override
  Widget build(BuildContext context) {
    return ListTaxesView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    await widget.viewModel.loadData();
  }
}
