import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_convenio_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_description_form.dart';
import 'package:flutter/material.dart';

class ServicoPacienteForm extends ServicoDescriptionForm {
  ServicoPacienteForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = "Qual o paciente?";

  @override
  ServicoPacienteFormState createState() => ServicoPacienteFormState();
}

class ServicoPacienteFormState extends ServicoDescriptionFormState {
  @override
  void submit() {
    Servico tempServico = widget.servico;
    tempServico.paciente = fieldController.text;
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServicoConvenioForm(servico: tempServico)));
  }
}
