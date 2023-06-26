import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_observacao_form.dart';
import '../../../shared/screens/forms/servico/servico_paciente_form.dart';
import 'service_description_view.dart';

abstract class ServiceDescriptionProtocol extends ServiceDescriptionViewModelProtocol {
  void Function(Servico service)? onTapNextStep;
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
    widget.viewModel.onTapNextStep = (service) {
      switch (service.tipo?.description) {
        case 'Convênio':
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoPacienteForm(servico: service)));
          break;
        case 'Particular':
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoPacienteForm(servico: service)));
          break;
        default:
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoObservacaoForm(servico: service)));
      }
    };
  }
}
