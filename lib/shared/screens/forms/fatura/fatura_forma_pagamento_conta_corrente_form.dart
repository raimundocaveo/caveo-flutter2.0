import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:flutter/material.dart';

class FaturaFormaPagamentoContaCorrentForm extends StatefulWidget {
  final Fatura fatura;

  const FaturaFormaPagamentoContaCorrentForm({Key key, this.fatura})
      : super(key: key);

  @override
  _FaturaFormaPagamentoContaCorrentFormState createState() =>
      _FaturaFormaPagamentoContaCorrentFormState();
}

class _FaturaFormaPagamentoContaCorrentFormState
    extends State<FaturaFormaPagamentoContaCorrentForm> {
  @override
  Widget build(BuildContext context) {
    return FormView(
        pageTitle: "Faturar",
        title: "Digite as observações sobre sua forma de pagamento",
        content: Container());
  }
}
