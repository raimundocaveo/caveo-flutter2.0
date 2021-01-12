import 'package:caveo/shared/models/cliente_model.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/forms/shared/cliente_form_select.dart';
import 'package:flutter/material.dart';

class FaturaClienteForm extends StatefulWidget {
  FaturaClienteForm({Key key, this.fatura, this.tipoPessoa}) : super(key: key);
  final Fatura fatura;
  final String tipoPessoa;

  @override
  FaturaClienteFormState createState() => FaturaClienteFormState();
}

class FaturaClienteFormState extends State<FaturaClienteForm> {
  @override
  Widget build(BuildContext context) {
    return new ClienteFormSelect(
      pageTitle: "Faturar",
      tipoPessoa: widget.tipoPessoa,
      onSelected: onClienteSelected,
    );
  }

  void onClienteSelected(Cliente cliente) {
    Fatura tempFatura = widget.fatura ?? new Fatura();
    tempFatura.cliente = cliente;
  }
}
