import 'package:caveo/shared/components/dots_separator.dart';
import 'package:caveo/shared/components/form_view.dart';
import 'package:caveo/shared/components/page_container.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:flutter/material.dart';

class TributoReview extends StatelessWidget {
  final Tributo tributo;

  const TributoReview({Key key, @required this.tributo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      rounded: true,
      pageTitle: "Tributos",
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        _buildInformations(context),
        Spacer(),
        _buildActionButtons(context)
      ],
    );
  }

  Widget _buildInformations(BuildContext context) {
    return Column(
      children: [
        _buildLine(context,
            title: "Valor",
            value: "R\$ 2.567",
            valueStyle: Theme.of(context).textTheme.bodyText1.copyWith(
                fontWeight: FontWeight.bold, color: Color(0xFF0090FF))),
        _buildDotedLine(context),
        _buildLine(context, title: "Beneficiário", value: "Banco Bradesco S.A"),
        _buildLine(context, title: "CNPJ", value: "01.123.456/0001-01"),
        _buildLine(context,
            title: "Emissor",
            value: "Documento de Arrecadação do Simples Nacional"),
        _buildLine(context, title: "Vencimento", value: "30/07/2020"),
        _buildLine(context,
            title: "Código do boleto",
            value: "23793.38128 60041. 981444 48000 609205 1 84140000184832",
            breakLine: true),
      ],
    );
  }

  Widget _buildDotedLine(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: DotsSeparator(
        height: 1,
        color: Color(0xFF93979E),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        children: [
          RoundedButton(
            label: "Copiar código de barras",
            flat: true,
            leftIcon: Icon(Icons.copy)
          ),
          SizedBox(
            height: 16,
          ),
          RoundedButton(
            label: "Gerar boleto",
          )
        ],
      ),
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
