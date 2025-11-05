import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/router/routes/service_routes.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import 'patient_view.dart';

abstract class PatientProtocol extends PatientViewModelProtocol {
  void Function(Servico service)? goToHealthInsurance;
  void Function(Servico service)? goToServiceObservation;
}

class PatientViewController extends StatefulWidget {
  final PatientProtocol viewModel;

  const PatientViewController({super.key, required this.viewModel});

  @override
  State<PatientViewController> createState() => _PatientViewControllerState();
}

class _PatientViewControllerState extends State<PatientViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return PatientView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToHealthInsurance = (service) {
      context.push(ServiceRoutes.insurance, extra: service);
    };

    widget.viewModel.goToServiceObservation = (service) {
      context.push(ServiceRoutes.serviceObservation, extra: EditableFormArgument(value: service));
    };
  }
}
