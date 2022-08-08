import 'dart:convert';

import 'package:flutter/material.dart';

import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import '../../components/dots_separator.dart';
import '../../components/page_container.dart';
import '../../components/rounded_button.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/tributo_model.dart';
import '../../utils/alert_utils.dart';
import '../../utils/clipboard_utils.dart';
import '../../utils/date_format_utils.dart';
import '../../utils/launch_url.dart';

class TributoReview extends StatelessWidget {
  Tributo tributo;

  TributoReview({Key key, this.tributo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_imposto);
    _buildTributeArgs(context);
    return PageContainer(
      pageTitle: 'Dados do boleto',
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
            children: const [
              Icon(CaveoIcons.money, size: 20, color: Color(0xFF93979E)),
              SizedBox(
                width: 8,
              ),
              Text(
                'Valor',
                style: ApplicationTypography.labelReviews,
              ),
            ],
          ),
          Text(
            'R\$ ${tributo.value}',
            style: ApplicationTypography.labelDestaqueValor,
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
            children: const [
              Icon(CaveoIcons.archive_text, size: 20, color: Color(0xFF93979E)),
              SizedBox(
                width: 8,
              ),
              Text(
                'Código do boleto',
                style: ApplicationTypography.labelReviews,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              tributo.billCode,
              style: ApplicationTypography.labelReviewResult,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInformations(BuildContext context) {
    final rows = <Widget>[_buildValorLine(), _buildDotedLine(context)];

    if (tributo?.issuer != null) {
      rows.add(_buildLine(context, icon: CaveoIcons.bank, title: 'Emissor', value: tributo.issuer));
    }

    if (tributo?.issuer != null) {
      rows.add(_buildLine(context,
          icon: CaveoIcons.calendar, title: 'Vencimento', value: DateFormatUtils.yMd(tributo.deadline)));
    }

    if (tributo?.billCode != null) {
      rows.add(_buildBoletoLine());
    }

    return Column(children: rows);
  }

  Widget _buildDotedLine(BuildContext context) {
    return const DotsSeparator(height: 1);
  }

  Widget _buildActionButtons(BuildContext context) {
    final buttons = <Widget>[];

    if (tributo.billCode != null) {
      buttons.add(
        RoundedButton(
            label: 'Copiar código de barras',
            flat: true,
            leftIcon: const Icon(Icons.copy),
            onPressed: () {
              try {
                ClipboardUtils.copy(tributo.billCode);
                AlertUtils.notifySuccess(
                  context: context,
                  message: 'Código de barras copiado.',
                );
                EventTrigger.triggerEvent(event: Event.copiar_codigo);
              } on Exception {
                AlertUtils.notifySuccess(
                  context: context,
                  message: 'Erro ao copiar o código de barras.',
                );
              }
            }),
      );

      buttons.add(const SizedBox(height: 16));
    }

    if (tributo.file != '') {
      buttons.add(
        RoundedButton(
          label: 'Gerar boleto',
          onPressed: () async {
            await EventTrigger.triggerEvent(event: Event.gerou_boleto);
            await LaunchUrl.launchInBrowser(tributo.file);
          },
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        children: buttons,
      ),
    );
  }

  Widget _buildLine(BuildContext context, {IconData icon, String title, String value}) {
    const grayColor = Color(0xFF93979E);

    final children = <Widget>[];

    children.add(
      Padding(
        padding: const EdgeInsets.only(),
        child: Icon(
          icon ?? Icons.home,
          color: grayColor,
          size: 20,
        ),
      ),
    );

    final _titleWidget = Text(
      title,
      style: ApplicationTypography.labelReviews,
    );
    final _valueWidget = Text(
      value,
      style: ApplicationTypography.labelReviewResult,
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
      margin: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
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
