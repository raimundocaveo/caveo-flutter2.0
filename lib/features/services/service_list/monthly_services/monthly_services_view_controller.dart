import 'package:flutter/material.dart';

import 'monthly_services_view.dart';

class MonthlyServices extends StatefulWidget {
  final MonthlyServicesViewModelProtocol viewModel;
  const MonthlyServices({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _MonthlyServices();
}

class _MonthlyServices extends State<MonthlyServices> {
  @override
  Widget build(BuildContext context) {
    return MonthlyServicesView(viewModel: widget.viewModel);
  }
}
