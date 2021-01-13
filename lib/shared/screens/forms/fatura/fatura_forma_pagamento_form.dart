import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_forma_pagamento_observacoes_form.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_resumo_header.dart';
import 'package:flutter/material.dart';

class FaturaFormaPagamentoForm extends StatefulWidget {
  final Fatura fatura;

  const FaturaFormaPagamentoForm({Key key, this.fatura}) : super(key: key);

  @override
  _FaturaFormaPagamentoFormState createState() =>
      _FaturaFormaPagamentoFormState();
}

class _FaturaFormaPagamentoFormState extends State<FaturaFormaPagamentoForm> {
  @override
  Widget build(BuildContext context) {
    return FormView(
        pageTitle: "Faturar",
        title: "Escolha uma forma de pagamento",
        content: _buildPage(context));
  }

  Widget _buildPage(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [_buildHeader(context), _buildList(context)],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: FaturaResumoHeader(
        fatura: widget.fatura,
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    final onPressed = () {
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  FaturaFormaPagamentoObservacoesForm(fatura: widget.fatura)));
    };

    return Column(
      children: [
        _buildListItem(
            descricao: "Conta corrente",
            icon: CaveoIcons.conta,
            onPressed: onPressed),
        _buildListItem(
            descricao: "Cheque", icon: CaveoIcons.cartao, onPressed: onPressed),
        _buildListItem(
            descricao: "Dinheiro",
            icon: CaveoIcons.money,
            onPressed: onPressed),
        _buildListItem(
            descricao: "Outros", icon: CaveoIcons.outros, onPressed: onPressed),
      ],
    );
  }

  Widget _buildListItem({String descricao, IconData icon, Function onPressed}) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
            color: Color(0xFFE9EEF6),
            borderRadius: BorderRadius.circular(50.0)),
        child: Row(
          children: [Icon(icon), Spacer(), Text(descricao)],
        ),
      ),
    );
  }
}
