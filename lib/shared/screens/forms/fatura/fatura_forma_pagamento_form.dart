import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:caveo/shared/models/forma_recebimento.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_forma_pagamento_conta_corrente_form.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_observacoes_form.dart';
import 'package:caveo/shared/screens/forms/fatura/fatura_resumo_header.dart';
import 'package:caveo/shared/services/forma_recebimento_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
        content: Expanded(child: _buildPage(context)));
  }

  Widget _buildPage(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          _buildHeader(context),
          Consumer<FormaRecebimentoService>(
            builder: (_, service, child) {
              return Expanded(child: _buildList(context, service));
            },
          ),
        ],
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

  Widget _buildList(BuildContext context, FormaRecebimentoService service) {
    final onPressed = (FormaRecebimento formaRecebimento) {
      final fatura =  widget.fatura;
      fatura.formaRecebimento = formaRecebimento;

      if (formaRecebimento.nome.contains("Conta")) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => FaturaFormaPagamentoContaCorrenteForm(
                    fatura: fatura,
                    formaRecebimento: formaRecebimento)));
      } else {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => FaturaObservacoesForm(
                    fatura: fatura)));
      }
    };

    return FutureBuilder(
      future: service.list(),
      builder: (context, AsyncSnapshot<List<FormaRecebimento>> snapshot) {
        if (snapshot.hasError) return Text("Error");
        if (!snapshot.hasData)
          return Center(
            child: CircularProgressIndicator(),
          );

        final items = snapshot.data;

        return Column(
            children: items
                .map((e) => _buildListItem(
                    descricao: e.nome,
                    icon: CaveoIcons.conta,
                    onPressed: () => onPressed(e)))
                .toList());
      },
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
