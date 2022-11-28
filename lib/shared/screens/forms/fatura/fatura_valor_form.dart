import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../features/invoice/billing_date/invoice_date_view_controller.dart';
import '../../../../features/invoice/models/args_invoice_date.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../components/form_view.dart';
import '../../../components/rounded_button.dart';
import '../../../models/fatura_model.dart';
import '../../../models/servico_model.dart';
import '../../../utils/currency _input_formatter.dart';
import '../../../utils/input.dart';
import 'fatura_resumo_header.dart';

class FaturaValorForm extends StatefulWidget {
  final Fatura fatura;
  final bool isEditMode;

  const FaturaValorForm({super.key, required this.fatura, this.isEditMode = false});

  @override
  _FaturaValorFormState createState() => _FaturaValorFormState();
}

class _FaturaValorFormState extends State<FaturaValorForm> {
  double valorFatura = 0;
  late TextEditingController textEditingController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
    _addInvoiceAmount(widget.fatura.servicos ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
        pageTitle: 'Faturar',
        title: 'Qual o valor que deve constar na Nota Fiscal?',
        content: _buildPage(context),
        floatingActionButton: _buildSubmitButton(context));
  }

  Widget _buildPage(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          _buildHeader(context),
          const SizedBox(height: 30),
          _buildForm(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return FaturaResumoHeader(fatura: widget.fatura);
  }

  Widget _buildForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          ClearableInput(
            labelText: 'Valor',
            inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly, CurrencyInputFormatter()],
            controller: textEditingController,
            keyboardType: TextInputType.number,
            validator: (String? val) {
              if (val!.isEmpty) {
                return 'Digite o valor';
              }
            },
            onChange: (_) => _formKey.currentState!.save(),
            onSaved: (String? value) async {
              setState(() {
                valorFatura = _removeCurrencyPattern(value!);
              });
            },
          )
        ],
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    final disabled = valorFatura <= 0;

    return Container(
      padding: const EdgeInsets.only(left: 32),
      child: RoundedButton(
        disabled: disabled,
        label: 'Continuar',
        onPressed: () {
          _formKey.currentState!.validate();
          _formKey.currentState!.save();
          if (valorFatura > 0) nextStep(valorFatura);
        },
      ),
    );
  }

  void nextStep(double valor) {
    final invoice = widget.fatura;
    invoice.total = valor;
    final arguments = ArgumentsInvoiceDate(invoice: invoice, isEditable: false);

    if (widget.isEditMode) {
      Navigator.pop(context, valor);
    } else {
      Navigator.pushNamed(context, InvoiceDateViewController.route, arguments: arguments);
    }
  }

  double _removeCurrencyPattern(String value) {
    return double.tryParse(value.replaceRange(0, 3, '').replaceAll('.', '').replaceAll(',', '.')) ?? 0;
  }

  void _addInvoiceAmount(List<Servico> service) {
    for (final value in service) {
      valorFatura += value.valorServico as double;
    }

    setState(() {
      textEditingController.text = valorFatura.toMoney();
    });
  }
}
