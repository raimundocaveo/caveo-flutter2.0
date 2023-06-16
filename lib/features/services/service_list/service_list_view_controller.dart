import 'package:flutter/material.dart';

import 'service_lis_view.dart';

abstract class ServiceListProtocol extends ServiceListViewModelProtocol {}

class ServiceListViewController<ViewModel extends ServiceListProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ServiceListViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceListViewControlleState();
}

class _ServiceListViewControlleState extends State<ServiceListViewController> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceListView(viewModel: widget.viewModel);
  }
}
