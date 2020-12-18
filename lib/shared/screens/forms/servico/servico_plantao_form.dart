import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/models/subtipo_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_observacao_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_subtipo_form.dart';
import 'package:flutter/material.dart';

class ServicoPlantaoForm extends ServicoSubtipoForm {
  ServicoPlantaoForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = "Selecione o tipo de plantão";

  @override
  ServicoPlantaoFormState createState() => ServicoPlantaoFormState();
}

class ServicoPlantaoFormState extends ServicoSubtipoFormState {
  @override
  void selected(Subtipo subtipo) {
    Servico tempServico = widget.servico;
    tempServico.subtipo = subtipo;
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ServicoObservacaoForm(servico: tempServico)));
  }
}
