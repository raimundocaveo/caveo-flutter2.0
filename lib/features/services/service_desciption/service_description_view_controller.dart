import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../di/service_factory.dart';
import 'service_description_view.dart';

abstract class ServiceDescriptionProtocol extends ServiceDescriptionViewModelProtocol {
  bool Function()? verifyKeyboard;
  void Function(Servico service)? goToPatient;
  void Function(Servico service)? goToObservation;

  void getSuggestionsDescription();
}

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
    _bind();
    widget.viewModel.getSuggestionsDescription();
  }

  @override
  void dispose() {
    widget.viewModel.descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceDescriptionView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToObservation = (service) {
      final serviceArgument = EditableFormArgument(value: service);
      Navigator.of(context).pushNamed(ServiceFactory.serviceObservationRoute, arguments: serviceArgument);
    };

    widget.viewModel.goToPatient = (service) {
      context.push(ServiceFactory.patientRoute, extra: service);
    };

    widget.viewModel.verifyKeyboard = () {
      return MediaQuery.of(context).viewInsets.bottom != 0;
    };
  }
}
