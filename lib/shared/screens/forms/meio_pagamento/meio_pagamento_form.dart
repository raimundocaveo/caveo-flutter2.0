// ignore_for_file: null_aware_in_logical_operator

import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/forma_recebimento.dart';
import 'package:caveo/shared/models/meio_pagamento.dart';
import 'package:caveo/shared/models/myself_model.dart';
import 'package:caveo/shared/services/auth_service.dart';
import 'package:caveo/shared/services/meio_pagamento_service.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:caveo/shared/utils/input.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MeioPagamentoForm extends StatefulWidget {
  final FormaRecebimento formaRecebimento;

  const MeioPagamentoForm({Key key, @required this.formaRecebimento}) : super(key: key);

  @override
  _MeioPagamentoFormState createState() => _MeioPagamentoFormState();
}

class _MeioPagamentoFormState extends State<MeioPagamentoForm> {
  String banco;
  String agencia;
  String conta;
  bool isLoading = false;

  TextEditingController bancoEditingController;
  TextEditingController agenciaEditingController;
  TextEditingController contaEditingController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    bancoEditingController = new TextEditingController();
    agenciaEditingController = new TextEditingController();
    contaEditingController = new TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return FormView(
      pageTitle: "Faturar",
      title: "Cadastrar uma nova conta corrente",
      floatingActionButton: _buildSubmitButton(context),
      content: Container(
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        child: Column(
          children: [buildForm(context)],
        ),
      ),
    );
  }

  Widget buildForm(BuildContext context) {
    return Form(
        key: _formKey,
        child: Column(
          children: [
            _buildFieldBanco(context),
            SizedBox(height: 25),
            _buildFieldAgencia(context),
            SizedBox(height: 25),
            _buildFieldConta(context),
          ],
        ));
  }

  Widget _buildFieldBanco(BuildContext context) {
    return ClearableInput(
      controller: bancoEditingController,
      labelText: "Banco",
      validator: (String val) {
        if (val.isEmpty) {
          return "Digite o nome do banco";
        }
      },
      onChange: () => _formKey.currentState.save(),
      onSaved: (String value) async {
        setState(() {
          banco = value;
        });
      },
    );
  }

  Widget _buildFieldAgencia(BuildContext context) {
    return ClearableInput(
      controller: agenciaEditingController,
      labelText: "Agência",
      keyboardType: TextInputType.number,
      validator: (String val) {
        if (val.isEmpty) {
          return "Digite o número da agência";
        }
      },
      onChange: () => _formKey.currentState.save(),
      onSaved: (String value) async {
        setState(() {
          agencia = value;
        });
      },
    );
  }

  Widget _buildFieldConta(BuildContext context) {
    return ClearableInput(
      controller: contaEditingController,
      labelText: "Conta",
      keyboardType: TextInputType.number,
      validator: (String val) {
        if (val.isEmpty) {
          return "Digite o número da agência";
        }
      },
      onChange: () => _formKey.currentState.save(),
      onSaved: (String value) async {
        setState(() {
          conta = value;
        });
      },
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    final isValid = (banco != null) && (agencia != null) && (conta != null);
    return Padding(
      padding: EdgeInsets.only(left: 32),
      child: RoundedButton(
        disabled: !isValid,
        loading: isLoading,
        label: "Salvar e continuar",
        onPressed: () async {
          _formKey.currentState.validate();
          _formKey.currentState.save();

          if (isValid) {
            // ignore: await_only_futures
            await doCreate(context);
          }
        },
      ),
    );
  }

  void doCreate(BuildContext context) async {
    try {
      final service = Provider.of<MeioPagamentoService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      Myself myself = await authService.myself();
      MeioPagamento meioPagamento = MeioPagamento();

      meioPagamento.nome = banco;
      meioPagamento.agencia = agencia;
      meioPagamento.conta = conta;
      meioPagamento.formaRecebimento = widget.formaRecebimento;
      meioPagamento.empresa = myself.empresa;

      setState(() {
        isLoading = true;
      });

      final response = await service.create(meioPagamento);

      if (response.ok)
        Navigator.pop(context, response.entity);
      else
        AlertUtils.notifyError(
          context: context,
          message: "Não foi possível cadastrar o meio de pagamento",
        );
    } catch (e) {
      print(e);

      AlertUtils.notifyError(
        context: context,
        message: "Erro ao criar o meio de pagamento.",
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}
