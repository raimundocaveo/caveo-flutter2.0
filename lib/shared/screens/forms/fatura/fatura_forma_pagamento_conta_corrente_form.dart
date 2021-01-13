import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/models/forma_recebimento.dart';
import 'package:caveo/shared/models/meio_pagamento.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_observacoes_form.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_review.dart';
import 'package:caveo/shared/screens/forms/meio_pagamento/meio_pagamento_form.dart';
import 'package:caveo/shared/services/meio_pagamento_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FaturaFormaPagamentoContaCorrenteForm extends StatefulWidget {
  final Fatura fatura;
  final FormaRecebimento formaRecebimento;

  const FaturaFormaPagamentoContaCorrenteForm(
      {Key key, this.fatura, this.formaRecebimento})
      : super(key: key);

  @override
  _FaturaFormaPagamentoContaCorrenteFormState createState() =>
      _FaturaFormaPagamentoContaCorrenteFormState();
}

class _FaturaFormaPagamentoContaCorrenteFormState
    extends State<FaturaFormaPagamentoContaCorrenteForm> {
  MeioPagamento meioPagamento;

  @override
  Widget build(BuildContext context) {
    return FormView(
        pageTitle: "Faturar",
        title: "Selecione uma conta corrente cadastrada",
        floatingActionButton: _buildSubmitButton(context),
        content: Expanded(child: _buildPage(context)));
  }

  Widget _buildPage(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Consumer<MeioPagamentoService>(
            builder: (_, service, child) {
              return _buildSelect(context, service);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSelect(context, service) {
    return FutureBuilder(
        future: service.list(),
        builder: (context, AsyncSnapshot<List<MeioPagamento>> snapshot) {
          if (snapshot.hasError) return Text("Error");
          if (!snapshot.hasData)
            return Center(
              child: CircularProgressIndicator(),
            );

          return Row(
            children: [
              Expanded(child: _buildDropdownButton(context, snapshot.data)),
              _buildCreateButton(context),
            ],
          );
        });
  }

  Widget _buildDropdownButton(context, List<MeioPagamento> items) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: DropdownButton<MeioPagamento>(
          value: meioPagamento,
          elevation: 16,
          onChanged: (MeioPagamento newValue) {
            setState(() {
              meioPagamento = newValue;
            });
          },
          items: items
              .map((value) => DropdownMenuItem<MeioPagamento>(
                    value: value,
                    child: _buildItemLabel(value),
                  ))
              .toList()),
    );
  }

  Widget _buildItemLabel(MeioPagamento item) {
    final textStyle = Theme.of(context).textTheme.caption;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(item.nome),
      Row(
        children: [
          Text(
            "Agência: ${item.agencia}",
            style: textStyle,
          ),
          SizedBox(
            width: 16,
          ),
          Text(
            "Conta: ${item.conta}",
            style: textStyle,
          ),
        ],
      )
    ]);
  }

  Widget _buildCreateButton(BuildContext context) {
    return IconButton(icon: Icon(Icons.add), onPressed: () async {
      final created = await doCreate();
      if(created != null) nextStep(context, created);
    });
  }

  Future<MeioPagamento> doCreate() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) =>
              MeioPagamentoForm(formaRecebimento: widget.formaRecebimento)),
    );

    return result;
  }

  void nextStep(BuildContext context, MeioPagamento meioPagamento) {
    Fatura fatura = widget.fatura;
    fatura.formaRecebimento = meioPagamento.formaRecebimento;
    fatura.meioPagamento = meioPagamento;

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => FaturaObservacoesForm(fatura: fatura,)));
  }

  Widget _buildSubmitButton(BuildContext context) {
    final disabled = meioPagamento == null;

    return Container(
      padding: EdgeInsets.only(left: 32),
      child: RoundedButton(
          disabled: disabled,
          label: "Continuar",
          onPressed: () {
            if (meioPagamento != null) nextStep(context, meioPagamento);
          }),
    );
  }
}
