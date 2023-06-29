import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_convenio_form.dart';
import '../../../shared/screens/forms/servico/servico_observacao_form.dart';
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
      Navigator.push(context, MaterialPageRoute(builder: (_) => ServicoConvenioForm(servico: service)));
    };

    widget.viewModel.goToServiceObservation = (service) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => ServicoObservacaoForm(servico: service)));
    };
  }
}
