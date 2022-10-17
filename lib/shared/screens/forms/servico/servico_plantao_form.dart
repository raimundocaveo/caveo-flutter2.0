import 'package:flutter/material.dart';

import '../../../models/servico_model.dart';
import '../../../models/subtipo_model.dart';
import 'servico_observacao_form.dart';
import 'servico_subtipo_form.dart';

class ServicoPlantaoForm extends ServicoSubtipoForm {
  @override
  final Servico servico;
  @override
  final String title = 'Selecione o tipo de plantão';

  const ServicoPlantaoForm({
    super.key,
    required this.servico,
  }) : super(servico: servico);

  @override
  ServicoPlantaoFormState createState() => ServicoPlantaoFormState();
}

class ServicoPlantaoFormState extends ServicoSubtipoFormState {
  @override
  void selected(Subtipo subtipo) {
    final tempServico = widget.servico;
    tempServico.subtipo = subtipo;
    Navigator.push(context, MaterialPageRoute(builder: (context) => ServicoObservacaoForm(servico: tempServico)));
  }
}
