import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_description_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_subtipo_form.dart';
import 'package:flutter/material.dart';

class ServicoObservacaoForm extends ServicoDescriptionForm {
  ServicoObservacaoForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = "Qual o paciente?";

  @override
  ServicoObservacaoFormState createState() => ServicoObservacaoFormState();
}

class ServicoObservacaoFormState extends ServicoDescriptionFormState {
  @override
  void submit() {
    Servico tempServico = widget.servico;
    tempServico.observacoes = fieldController.text;
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServicoSubtipoForm(servico: tempServico)));
  }
}
