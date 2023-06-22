import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/plantao/calendar_view.dart';
import 'service_type_view.dart';

abstract class ServiceTypeProtocol extends ServiceTypeViewModelProtocol {
  void Function(Servico service)? onTapDuty;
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
    widget.viewModel.onTapDuty = (Servico service) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => CalendarView(servico: service)));
    };
  }
}
