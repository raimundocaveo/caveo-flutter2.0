import 'package:flutter/material.dart';

abstract class MonthlyServicesViewModelProtocol {
  String get startDate;
  String get endDate;
}

class MonthlyServicesView extends StatelessWidget {
  final MonthlyServicesViewModelProtocol viewModel;
  const MonthlyServicesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Text('${viewModel.endDate}\n${viewModel.endDate}');
  }
}
