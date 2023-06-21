import 'package:flutter/material.dart';

import 'service_medical_duty_type_view.dart';

abstract class ServiceDutyTypeProtocol extends ServiceDutyTypeViewModelProtocol {}

class ServiceDutyTypeViewController<ViewModel extends ServiceDutyTypeProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ServiceDutyTypeViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceDutyTypeViewControllerState();
}

class _ServiceDutyTypeViewControllerState extends State<ServiceDutyTypeViewController> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceDutyTypeView(viewModel: widget.viewModel);
  }
}
