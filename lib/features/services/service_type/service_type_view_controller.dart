import 'package:flutter/material.dart';

import 'service_type_view.dart';

abstract class ServiceTypeProtocol extends ServiceTypeViewModelProtocol {
  void Function()? onTapduty;
  void Function()? onTapOthers;
  void Function()? onTapParticular;
  void Function()? onTapHealthInsurance;
}

class ServiceTypeViewController<ViewModel extends ServiceTypeProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ServiceTypeViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceTypeViewControllerState();
}

class _ServiceTypeViewControllerState extends State<ServiceTypeViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceTypeView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapduty = () {};

    widget.viewModel.onTapOthers = () {};

    widget.viewModel.onTapParticular = () {};

    widget.viewModel.onTapHealthInsurance = () {};
  }
}
