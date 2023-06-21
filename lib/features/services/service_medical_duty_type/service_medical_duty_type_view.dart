import 'package:flutter/material.dart';

abstract class ServiceDutyTypeViewModelProtocol with ChangeNotifier {}

class ServiceDutyTypeView extends StatelessWidget {
  final ServiceDutyTypeViewModelProtocol viewModel;
  const ServiceDutyTypeView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
}
