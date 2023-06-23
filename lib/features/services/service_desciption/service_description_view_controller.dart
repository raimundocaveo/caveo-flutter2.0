import 'package:flutter/material.dart';

import 'service_description_view.dart';

abstract class ServiceDescriptionProtocol extends ServiceDescriptionViewModelProtocol {}

class ServiceDescriptionViewController extends StatefulWidget {
  final ServiceDescriptionProtocol viewModel;

  const ServiceDescriptionViewController({super.key, required this.viewModel});

  @override
  State<ServiceDescriptionViewController> createState() => _ServiceDescriptionViewControllerState();
}

class _ServiceDescriptionViewControllerState extends State<ServiceDescriptionViewController> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceDescriptionView(viewModel: widget.viewModel);
  }

  void _bind() {}
}
