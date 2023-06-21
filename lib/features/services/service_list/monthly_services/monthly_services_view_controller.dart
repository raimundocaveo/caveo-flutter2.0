import 'package:flutter/material.dart';

import '../../di/service_factory.dart';
import 'monthly_services_view.dart';

class MonthlyServices extends StatefulWidget {
  final MonthlyServicesViewModelProtocol viewModel;
  const MonthlyServices({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _MonthlyServices();
}

class _MonthlyServices extends State<MonthlyServices> with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    _tabController = TabController(length: widget.viewModel.tabs.length, vsync: this);
    return MonthlyServicesView(
      viewModel: widget.viewModel,
      tabController: _tabController,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  void _bind() {
    widget.viewModel.onTapNewService = () {
      Navigator.of(context).pushNamed(ServiceFactory.serviceTypeRoute);
    };
  }
}
