import 'package:flutter/material.dart';

import '../../../models/servico_model.dart';
import 'servico_description_form.dart';
import 'servico_review.dart';
import 'servico_valor_form.dart';

class ServicoObservacaoForm extends ServicoDescriptionForm {
  @override
  final bool editMode;
  @override
  final Servico? servico;
  @override
  final String title = 'Alguma observação?';

  const ServicoObservacaoForm({super.key, this.servico, this.editMode = false});

  @override
  ServicoObservacaoFormState createState() => ServicoObservacaoFormState();
}

class ServicoObservacaoFormState extends ServicoDescriptionFormState {
  @override
  void submit() {
    final tempServico = widget.servico;
    tempServico!.observacoes = fieldController.text;

    if (widget.editMode) {
      Navigator.pop(context, fieldController.text);
    } else {
      if (widget.servico!.tipo!.description == 'Plantão') {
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
            builder: (context) => ServicoReview(servico: tempServico, enableSubmit: true),
          ),
        );
      }
    }
  }
}
