import 'dart:convert';

import 'package:caveo/shared/components/dots_separator.dart';
import 'package:caveo/shared/components/page_container.dart';
import 'package:caveo/shared/components/rounded_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:caveo/shared/utils/alert_utils.dart';
import 'package:caveo/shared/utils/clipboard_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';

import '../../utils/app_text_styles.dart';
import '../../utils/date_format_utils.dart';

class TributoReview extends StatefulWidget {
  final Tributo tributo;

  TributoReview({Key key, this.tributo}) : super(key: key);

  @override
  State<TributoReview> createState() => _TributoReviewState();
}

class _TributoReviewState extends State<TributoReview> {

  // @override
  // void initState() {
  //
  //   if(widget.tributo == null){
  //     var x = ModalRoute.of(context).settings.arguments as String ?? 'asd';
  //     print('PRINTANDO X ===============');
  //     print(x);
  //     Map<String, dynamic> tributoMap = jsonDecode(x);
  //     widget.tributo = Tributo.fromJson(tributoMap);
  //   }
  //   super.initState();
  // }


  @override
  Widget build(BuildContext context) {
    return PageContainer(
      rounded: true,
      pageTitle: "Dados do boleto",
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [_buildInformations(context), Spacer(), _buildActionButtons(context)],
    );
  }

  Widget _buildValorLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(CaveoIcons.money, size: 20, color: Color(0xFF93979E)),
              SizedBox(
                width: 8,
              ),
              Text(
                'Valor',
                style: TextStyles.labelReviews,
              ),
            ],
          ),
          Text(
            'R\$ ${widget.tributo.valor}',
            style: TextStyles.labelDestaqueValor,
          ),
        ],
      ),
    );
  }

  Widget _buildBoletoLine() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(CaveoIcons.archive_text, size: 20, color: Color(0xFF93979E)),
              SizedBox(
                width: 8,
              ),
              Text(
                'Código do boleto',
                style: TextStyles.labelReviews,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              widget.tributo.codigoBoleto,
              style: TextStyles.labelReviewResult,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    List<Widget> rows = [_buildValorLine(), _buildDotedLine(context)];

    if (widget.tributo?.cnpjBeneficiario != '') {
      rows.add(_buildLine(context, icon: CaveoIcons.suitcase, title: "CNPJ", value: widget.tributo.cnpjBeneficiario ?? ""));
    }

    if (widget.tributo?.emissor != null) {
      rows.add(_buildLine(context, icon: CaveoIcons.bank, title: "Emissor", value: widget.tributo.emissor));
    }

    if (widget.tributo?.emissor != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.calendar, title: "Vencimento", value: DateFormatUtils.yMd(widget.tributo.vencimento)));
    }

    if (widget.tributo?.codigoBoleto != null) {
      rows.add(_buildBoletoLine());
    }

    return Column(children: rows);
  }

  Widget _buildDotedLine(BuildContext context) {
    return DotsSeparator(
      height: 1,
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    List<Widget> buttons = [];

    if (widget.tributo.codigoBoleto != null) {
      buttons.add(RoundedButton(
          label: "Copiar código de barras",
          flat: true,
          leftIcon: Icon(Icons.copy),
          onPressed: () {
            try {
              ClipboardUtils.copy(widget.tributo.codigoBoleto);
              AlertUtils.notifySuccess(
                context: context,
                message: "Código de barras copiado.",
              );
            } catch (e) {
              AlertUtils.notifySuccess(
                context: context,
                message: "Erro ao copiar o código de barras.",
              );
            }
          }));

      buttons.add(SizedBox(height: 16));
    }

    if (widget.tributo.arquivo != '') {
      buttons.add(RoundedButton(
        label: "Gerar boleto",
        onPressed: () async {
          await _launchInBrowser(widget.tributo.arquivo);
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

  Widget _buildLine(BuildContext context, {IconData icon, String title, String value}) {
    Color grayColor = Color(0xFF93979E);

    List<Widget> children = [];

    children.add(Padding(
      padding: EdgeInsets.only(right: 0),
      child: Icon(
        icon ?? Icons.home,
        color: grayColor,
        size: 20,
      ),
    ));

    final _titleWidget = Text(
      title,
      style: TextStyles.labelReviews,
    );
    final _valueWidget = Text(
      value,
      style: TextStyles.labelReviewResult,
      textAlign: TextAlign.end,
    );

    children.add(Expanded(
        child: Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Align(alignment: Alignment.centerLeft, child: FittedBox(fit: BoxFit.scaleDown, child: _titleWidget)),
    )));
    children.add(SizedBox(
      width: 32.0,
    ));
    children.add(Expanded(
      flex: 2,
      child: _valueWidget,
    ));

    return Container(
      margin: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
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
