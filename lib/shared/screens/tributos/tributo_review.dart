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

import '../../utils/app_text_styles.dart';
import '../../utils/date_format_utils.dart';
import '../../utils/launch_url.dart';

class TributoReview extends StatelessWidget {
  Tributo tributo;

  TributoReview({Key key, this.tributo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    _buildTributeArgs(context);
    return PageContainer(
      pageTitle: "Dados do boleto",
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            _buildInformations(context),
            const Spacer(),
            _buildActionButtons(context),
          ],
        ),
      ),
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
            'R\$ ${tributo.valor}',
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
              tributo.codigoBoleto,
              style: TextStyles.labelReviewResult,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    List<Widget> rows = [_buildValorLine(), _buildDotedLine(context)];

    if (tributo?.cnpjBeneficiario != '') {
      rows.add(_buildLine(context, icon: CaveoIcons.suitcase, title: "CNPJ", value: tributo.cnpjBeneficiario ?? ""));
    }

    if (tributo?.emissor != null) {
      rows.add(_buildLine(context, icon: CaveoIcons.bank, title: "Emissor", value: tributo.emissor));
    }

    if (tributo?.emissor != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.calendar, title: "Vencimento", value: DateFormatUtils.yMd(tributo.vencimento)));
    }

    if (tributo?.codigoBoleto != null) {
      rows.add(_buildBoletoLine());
    }

    return Column(children: rows);
  }

  Widget _buildDotedLine(BuildContext context) {
    return const DotsSeparator(height: 1);
  }

  Widget _buildActionButtons(BuildContext context) {
    List<Widget> buttons = [];

    if (tributo.codigoBoleto != null) {
      buttons.add(
        RoundedButton(
            label: "Copiar código de barras",
            flat: true,
            leftIcon: const Icon(Icons.copy),
            onPressed: () {
              try {
                ClipboardUtils.copy(tributo.codigoBoleto);
                AlertUtils.notifySuccess(
                  context: context,
                  message: "Código de barras copiado.",
                );
              } on Exception catch (e) {
                AlertUtils.notifySuccess(
                  context: context,
                  message: "Erro ao copiar o código de barras.",
                );
              }
            }),
      );

      buttons.add(SizedBox(height: 16));
    }

    if (tributo.arquivo != '') {
      buttons.add(
        RoundedButton(
          label: "Gerar boleto",
          onPressed: () async {
            await LaunchUrl.launchInBrowser(tributo.arquivo);
          },
        ),
      );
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

    children.add(
      Padding(
        padding: EdgeInsets.only(right: 0),
        child: Icon(
          icon ?? Icons.home,
          color: grayColor,
          size: 20,
        ),
      ),
    );

    final _titleWidget = Text(
      title,
      style: TextStyles.labelReviews,
    );
    final _valueWidget = Text(
      value,
      style: TextStyles.labelReviewResult,
      textAlign: TextAlign.end,
    );

    children.add(
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Align(alignment: Alignment.centerLeft, child: FittedBox(fit: BoxFit.scaleDown, child: _titleWidget)),
        ),
      ),
    );
    children.add(
      const SizedBox(
        width: 32.0,
      ),
    );
    children.add(
      Expanded(
        flex: 2,
        child: _valueWidget,
      ),
    );

    return Container(
      margin: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      child: Row(
        children: children,
      ),
    );
  }

  void _buildTributeArgs(BuildContext context) {
    if (tributo == null) {
      final x = ModalRoute.of(context).settings.arguments as String;
      final Map<String, dynamic> tributeMap = jsonDecode(x);
      tributo = Tributo.fromJson(tributeMap);
    }
  }
}
