import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/models/servico_model.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_valor_form.dart';
import 'package:caveo/shared/screens/forms/shared/servico_form_select.dart';
import 'package:flutter/material.dart';

class FaturarServicosForm extends StatefulWidget {
  final Fatura fatura;

  const FaturarServicosForm({Key key, this.fatura}) : super(key: key);

  @override
  _FaturarServicosFormState createState() => _FaturarServicosFormState();
}

class _FaturarServicosFormState extends State<FaturarServicosForm> {
  @override
  Widget build(BuildContext context) {
    return ServicoFormSelect(
      pageTitle: "Faturar",
      onSubmit: (servicos) => nextStep(context, servicos),
    );
  }

  void nextStep(BuildContext context, List<Servico> servicos) {
    Fatura fatura = widget.fatura;
    fatura.servicos = servicos;

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => FaturaValorForm(fatura: fatura)));
  }
}
