import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_forma_pagamento_form.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_resumo_header.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:flutter/material.dart';

class FaturaValorForm extends StatefulWidget {
  final Fatura fatura;

  const FaturaValorForm({Key key, this.fatura}) : super(key: key);

  @override
  _FaturaValorFormState createState() => _FaturaValorFormState();
}

class _FaturaValorFormState extends State<FaturaValorForm> {
  double valorFatura = 0;
  TextEditingController textEditingController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    textEditingController = new TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
        pageTitle: "Faturar",
        title: "Qual o valor que deve constar na Nota Fiscal?",
        content: _buildPage(context),
        floatingActionButton: _buildSubmitButton(context));
  }

  Widget _buildPage(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          _buildHeader(context),
          _buildForm(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return FaturaResumoHeader(fatura: widget.fatura,);
  }

  Widget _buildForm(BuildContext context) {
    return Form(
        key: _formKey,
        child: Column(
          children: [
            ClearableInput(
              labelText: "Valor",
              hint: "R\$ 0,00",
              controller: textEditingController,
              keyboardType: TextInputType.number,
              validator: (String val) {
                if (val.isEmpty) {
                  return "Digite o valor";
                }
              },
              onChange: () => _formKey.currentState.save(),
              onSaved: (String value) async {
                setState(() {
                  valorFatura = double.tryParse(value) ?? 0;
                });
              },
            )
          ],
        ));
  }

  Widget _buildSubmitButton(BuildContext context) {
    final disabled = valorFatura <= 0;

    return Container(
      padding: EdgeInsets.only(left: 32),
      child: RoundedButton(
          disabled: disabled, label: "Continuar", onPressed: () {
            _formKey.currentState.validate();
            _formKey.currentState.save();
            if(valorFatura > 0) nextStep(context, valorFatura);
          }),
    );
  }

  void nextStep(BuildContext context, double valor) {
    Fatura fatura = widget.fatura;
    fatura.valorServicos = valor;

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                FaturaFormaPagamentoForm(fatura: fatura)));
  }
}
