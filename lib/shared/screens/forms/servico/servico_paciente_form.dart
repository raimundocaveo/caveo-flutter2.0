import 'package:flutter/material.dart';

import '../../../models/servico_model.dart';
import 'servico_convenio_form.dart';
import 'servico_description_form.dart';
import 'servico_observacao_form.dart';

class ServicoPacienteForm extends ServicoDescriptionForm {
  @override
  final bool editMode;
  @override
  final Servico servico;
  @override
  final String title = 'Qual o paciente?';

  const ServicoPacienteForm({Key key, this.servico, this.editMode = false}) : super(key: key);

  @override
  ServicoPacienteFormState createState() => ServicoPacienteFormState();
}

class ServicoPacienteFormState extends ServicoDescriptionFormState {
  @override
  void submit() {
    var tempServico = widget.servico;
    tempServico.paciente = fieldController.text;

    if (widget.editMode) {
      Navigator.pop(context, fieldController.text);
    } else {
      switch (widget.servico.tipo.description) {
        case 'Convênio':
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoConvenioForm(servico: tempServico)));
          break;
        case 'Particular':
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoObservacaoForm(servico: tempServico)));
          break;
        default:
          Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoObservacaoForm(servico: tempServico)));
      }
    }
  }
}
