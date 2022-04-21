import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/servico/servico_description_form.dart';
import 'package:caveo/shared/screens/forms/servico/servico_review.dart';
import 'package:flutter/material.dart';

import 'servico_valor_form.dart';

class ServicoObservacaoForm extends ServicoDescriptionForm {
  ServicoObservacaoForm({Key key, this.servico}) : super(key: key);
  final Servico servico;
  final String title = "Alguma observação?";

  @override
  ServicoObservacaoFormState createState() => ServicoObservacaoFormState();
}

class ServicoObservacaoFormState extends ServicoDescriptionFormState {
  @override
  void submit() {
    Servico tempServico = widget.servico;
    tempServico.observacoes = fieldController.text;

    if (widget.servico.tipo.descricao == 'Plantão') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ServicoValorForm(servico: tempServico),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ServicoReview(servico: tempServico),
        ),
      );
    }
  }
}
