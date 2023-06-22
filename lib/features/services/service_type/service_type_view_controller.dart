import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/plantao/calendar_view.dart';
import 'service_type_view.dart';

abstract class ServiceTypeProtocol extends ServiceTypeViewModelProtocol {
  void Function(String error)? onFailure;
  void Function(Servico service)? onTapTypeService;

  void getTypeService();
}

class ServiceTypeViewController extends StatefulWidget {
  final ServiceTypeProtocol viewModel;

  const ServiceTypeViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceTypeViewControllerState();
}

class _ServiceTypeViewControllerState extends State<ServiceTypeViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getTypeService();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceTypeView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapTypeService = (service) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => CalendarView(servico: service)));
    };
  }
}
