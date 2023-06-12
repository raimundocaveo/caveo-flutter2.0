import 'package:flutter/material.dart';

abstract class MonthlyInvoicesViewModelProtocol {
  String get firstDay;
  String get lastDay;
}

class MonthlyInvoicesView extends StatelessWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;
  const MonthlyInvoicesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const Text('faturas do mes'),
      Text('primeiro dia: ${viewModel.firstDay}'),
      Text('ultimo dia: ${viewModel.lastDay}'),
    ]);
  }
}
