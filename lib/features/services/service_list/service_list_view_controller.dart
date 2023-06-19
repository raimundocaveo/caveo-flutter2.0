import 'package:flutter/material.dart';

import 'service_lis_view.dart';

abstract class ServiceListProtocol extends ServiceListViewModelProtocol {
  void Function(Map<String, dynamic>)? onTapServiceItem;
}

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
    widget.viewModel.getRecentServices();
    // _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceListView(viewModel: widget.viewModel);
  }

  // void _bind() {
  //   widget.viewModel.onTapServiceItem = (arguments) {
  //     Navigator.push(
  //       context,

  //     );
  //   };
  // }
}
