import 'package:flutter/material.dart';

import '../../../models/servico_model.dart';
import '../../../models/subtipo_model.dart';
import 'servico_observacao_form.dart';
import 'servico_subtipo_form.dart';

class ServicoPlantaoForm extends ServicoSubtipoForm {
  ServicoPlantaoForm({Key key, this.servico}) : super(key: key);
  final Servico servico;

  final String title = 'Selecione o tipo de plantão';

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
