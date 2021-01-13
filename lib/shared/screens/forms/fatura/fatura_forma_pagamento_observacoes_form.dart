import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_resumo_header.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_review.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:flutter/material.dart';

class FaturaFormaPagamentoObservacoesForm extends StatefulWidget {
  final Fatura fatura;

  const FaturaFormaPagamentoObservacoesForm({Key key, this.fatura})
      : super(key: key);

  @override
  _FaturaFormaPagamentoObservacoesFormState createState() =>
      _FaturaFormaPagamentoObservacoesFormState();
}

class _FaturaFormaPagamentoObservacoesFormState
    extends State<FaturaFormaPagamentoObservacoesForm> {
  String observacoes = "";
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
        title: "Escolha uma forma de pagamento",
        floatingActionButton: _buildSubmitButton(context),
        content: _buildPage(context));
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
              labelText: "",
              hint: "observações",
              controller: textEditingController,
              keyboardType: TextInputType.number,
              onChange: () => _formKey.currentState.save(),
              onSaved: (String value) async {
                setState(() {
                  observacoes = value;
                });
              },
            )
          ],
        ));
  }

  Widget _buildSubmitButton(BuildContext context) {
    final disabled = observacoes.isEmpty;

    return Container(
      padding: EdgeInsets.only(left: 32),
      child: RoundedButton(
          disabled: disabled,
          label: "Continuar",
          onPressed: () {
            _formKey.currentState.validate();
            _formKey.currentState.save();
            if (observacoes.isNotEmpty) nextStep(context, observacoes);
          }),
    );
  }

  void nextStep(BuildContext context, String observacoes) {
    Fatura fatura = widget.fatura;
    fatura.observacoes = observacoes;

    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => FaturaReview(fatura: fatura, enableSubmit: true,)));
  }
}
