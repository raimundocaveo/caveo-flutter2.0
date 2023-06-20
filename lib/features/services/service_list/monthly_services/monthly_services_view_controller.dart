import 'package:flutter/material.dart';

import 'monthly_services_view.dart';

class MonthlyServicesViewController extends StatefulWidget {
  const MonthlyServicesViewController({super.key});

  @override
  State<StatefulWidget> createState() => _MonthlyServicesViewController();
}

class _MonthlyServicesViewController extends State<MonthlyServicesViewController> {
  @override
  Widget build(BuildContext context) {
    return const MonthlyServicesView();
  }
}
