import 'package:caveo/shared/components/dots_separator.dart';
import 'package:caveo/shared/components/page_container.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:caveo/shared/utils/clipboard_utils.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';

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
    List<Widget> rows = [
      _buildLine(context,
          icon: CaveoIcons.money,
          title: "Valor",
          value: tributo.valorFormatado,
          valueStyle: Theme.of(context)
              .textTheme
              .bodyText1
              .copyWith(fontWeight: FontWeight.bold, color: Color(0xFF0090FF))),
      _buildDotedLine(context)
    ];

    if (tributo?.boletoBenefiarioNome != null || tributo?.descricao != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.bank,
          title: "Beneficiário",
          value: tributo.boletoBenefiarioNome ?? tributo.descricao));
    }

    if (tributo?.boletoBenefiarioCnpj != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.suitcase,
          title: "CNPJ",
          value: tributo.boletoBenefiarioCnpj ?? ""));
    }

    if (tributo?.boletoBenefiarioEmissor != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.bank,
          title: "Emissor",
          value: tributo.boletoBenefiarioEmissor ?? ""));
    }

    if (tributo?.boletoBenefiarioEmissor != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.calendar, title: "Vencimento", value: "30/07/2020"));
    }

    if (tributo?.boletoLinhaDigitavel != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.archive_text,
          title: "Código do boleto",
          value: tributo.boletoLinhaDigitavel ?? "",
          breakLine: true));
    }

    return Column(children: rows);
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
    List<Widget> buttons = [];

    if (tributo.boletoLinhaDigitavel != null) {
      buttons.add(RoundedButton(
          label: "Copiar código de barras",
          flat: true,
          leftIcon: Icon(Icons.copy),
          onPressed: () {
            try {
              ClipboardUtils.copy(tributo.boletoLinhaDigitavel);
              AlertUtils.notifySuccess(
                context: context,
                message: "Código de barras copiado.",
              );
            } catch (e) {
              print(e);
              AlertUtils.notifySuccess(
                context: context,
                message: "Erro ao copiar o código de barras.",
              );
            }
          }));

      buttons.add(SizedBox(height: 16));
    }

    if (tributo.arquivo != null) {
      buttons.add(RoundedButton(
        label: "Gerar boleto",
        onPressed: () async {
          await _launchInBrowser(tributo.arquivo);
        },
      ));
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        children: buttons,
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

    children.add(Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Icon(
        icon ?? Icons.home,
        color: grayColor,
        size: 16,
      ),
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

  Future<void> _launchInBrowser(String url) async {
    print("URL $url");

    if (await canLaunch(url)) {
      await launch(
        url,
        forceSafariVC: false,
        forceWebView: false,
        headers: <String, String>{'my_header_key': 'my_header_value'},
      );
    } else {
      throw 'Could not launch $url';
    }
  }
}
