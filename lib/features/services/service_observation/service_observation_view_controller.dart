import 'package:flutter/material.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_review.dart';
import '../di/service_factory.dart';
import 'service_observation_view.dart';

abstract class ServiceObservationProtocol extends ServiceObservationViewModelProtocol {
  void Function(Servico service)? goToServicePrice;
  void Function(Servico service)? goToServiceDetails;
  void Function(String observation)? onTapEditObservation;
}

class ServiceObservationViewController extends StatefulWidget {
  final ServiceObservationProtocol viewModel;
  const ServiceObservationViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() {
    return _ServiceObservationViewController();
  }
}

class _ServiceObservationViewController extends State<ServiceObservationViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceObservationView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToServicePrice = (service) {
      final serviceArguments = EditableFormArgument<Servico>(value: service);
      Navigator.of(context).pushNamed(ServiceFactory.servicePriceRoute, arguments: serviceArguments);
    };

    widget.viewModel.goToServiceDetails = (service) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ServicoReview(
            servico: service,
            enableSubmit: true,
          ),
        ),
      );
    };

    widget.viewModel.onTapEditObservation = (observation) {
      Navigator.of(context).pop(observation);
    };
  }
}
