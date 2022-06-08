import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_convenio_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_description_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_observacao_form.dart';
import 'package:flutter/material.dart';

class ServicoPacienteForm extends ServicoDescriptionForm {
  final bool editMode;
  final Servico servico;
  final String title = "Qual o paciente?";

  const ServicoPacienteForm({Key key, this.servico, this.editMode = false}) : super(key: key);

  @override
  ServicoPacienteFormState createState() => ServicoPacienteFormState();
}

class ServicoPacienteFormState extends ServicoDescriptionFormState {
  @override
  void submit() {
    Servico tempServico = widget.servico;
    tempServico.paciente = fieldController.text;

    if(widget.editMode){
      Navigator.pop(context, fieldController.text);
    }else{
      switch (widget.servico.tipo.descricao) {
        case 'Convênio':
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ServicoConvenioForm(servico: tempServico)));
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
