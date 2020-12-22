import 'package:caveo/shared/models/fatura_model.dart';
import 'package:flutter/material.dart';

class FaturaView extends StatelessWidget {
  final Fatura fatura;

  const FaturaView({Key key, this.fatura}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Container(
      child: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        _buildDetails(context)
      ],
    );
  }

  Widget _buildDetails(BuildContext context) {
    return Column(
      children: [
        _buildLine(context, title: "Hospital", value: fatura.cliente.nome),
        _buildLine(context, title: "Contato financeiro", value: fatura.cliente.nome),
        _buildLine(context, title: "Servicos selecionados", value: fatura.servicosCount.toString()),
        _buildLine(context, title: "Valor", value: fatura.valorServicosFormatado),
        _buildLine(context, title: "Vencimento", value: fatura.dataVencimentoFormatada),
        _buildLine(context, title: "Observacoes", value: fatura.observacoes ?? ""),

      ],
    );
  }

  Widget _buildLine(BuildContext context,
      {IconData icon,
      String title,
      String value,
      TextStyle valueStyle,
      bool breakLine = false}) {
    Color grayColor = Color(0xFF93979E);
    Color blackColor = Color(0xFF39404A);

    TextStyle textStyleValue = (valueStyle ??
        Theme.of(context).textTheme.bodyText1.copyWith(color: blackColor));
    TextStyle textStyleTitle = textStyleValue.copyWith(color: grayColor);

    List<Widget> children = [];

    children.add(Icon(
      icon ?? Icons.home,
      color: grayColor,
    ));

    final _titleWidget = Text(
      title,
      style: textStyleTitle,
    );
    final _valueWidget =
        Text(value, style: textStyleValue, textAlign: TextAlign.end);

    if (breakLine) {
      children.add(Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [_titleWidget, _valueWidget],
      ));
    } else {
      children.add(Expanded(child: _titleWidget));
      children.add(SizedBox(
        width: 32.0,
      ));
      children.add(Expanded(
        flex: 2,
        child: _valueWidget,
      ));
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        children: children,
      ),
    );
  }
}