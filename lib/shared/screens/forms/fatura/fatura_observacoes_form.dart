import 'package:flutter/material.dart';

import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';
import '../../../utils/input.dart';
import 'fatura_resumo_header.dart';
import 'fatura_review.dart';

class FaturaObservacoesForm extends StatefulWidget {
  final Fatura fatura;

  const FaturaObservacoesForm({Key key, this.fatura}) : super(key: key);

  @override
  _FaturaObservacoesFormState createState() => _FaturaObservacoesFormState();
}

class _FaturaObservacoesFormState extends State<FaturaObservacoesForm> {
  String observacoes = '';
  TextEditingController textEditingController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: 'Faturar',
      title: 'Digite as observações sobre sua fatura',
      floatingActionButton: _buildSubmitButton(context),
      content: _buildPage(context),
    );
  }

  Widget _buildPage(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          _buildHeader(context),
          const SizedBox(height: 20),
          _buildForm(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return FaturaResumoHeader(
      fatura: widget.fatura,
    );
  }

  Widget _buildForm(BuildContext context) {
    return Form(
        key: _formKey,
        child: Column(
          children: [
            ClearableInput(
              labelText: 'Descrição',
              controller: textEditingController,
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
    const disabled = false;

    return Container(
      padding: const EdgeInsets.only(left: 32),
      child: RoundedButton(
        label: 'Continuar',
        onPressed: () {
          _formKey.currentState.validate();
          _formKey.currentState.save();
          nextStep(context, observacoes);
        },
      ),
    );
  }

  void nextStep(BuildContext context, String observacoes) {
    final fatura = widget.fatura;
    fatura.observation = observacoes;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FaturaReview(
          fatura: fatura,
          enableSubmit: true,
        ),
      ),
    );
  }
}
