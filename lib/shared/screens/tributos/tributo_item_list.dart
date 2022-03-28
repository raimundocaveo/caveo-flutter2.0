import 'package:caveo/shared/components/card_button.dart';
import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/tributo_model.dart';
import 'package:caveo/shared/screens/tributos/tributo_pagamento.dart';
import 'package:caveo/shared/screens/tributos/tributo_review.dart';
import 'package:flutter/material.dart';

import '../../utils/app_text_styles.dart';

class TributoItemList extends StatelessWidget {
  final Tributo tributo;
  final Function onPressed;

  const TributoItemList({Key key, @required this.tributo, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: CardButton(
        isTaxes: true,
        borderless: true,
        icon: _buildDate(),
        trailing: _buildActions(context),
        labelText:'R\$ ${tributo.valor}',
        subtitleText: tributo.emissor,
        onPressed: () {
          goToDetails(context);
        },
      ),
    );
  }

  Widget _buildDate() {
    return FittedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(tributo?.mes, style: TextStyles.mesIcon),
          Text(tributo?.ano.toString(), style: TextStyles.mesIcon)
        ],
      ),
    );
  }

  void goToDetails(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => TributoReview(tributo: tributo)));
  }

  Widget _buildActions(BuildContext context) {
    final iconColor = Color(0xFFBBC0C8);
    final paidColor = Color(0xFF12C869);
    return Row(
      children: [
        IconButton(
          icon: Icon(CaveoIcons.archive_text, color: iconColor),
          onPressed: () {
            goToDetails(context);
          },
        ),
        IconButton(
          icon: Icon(tributo.situacaoPagamentoMedico ? CaveoIcons.checked : CaveoIcons.check_empty,
              color: tributo.situacaoPagamentoMedico ? paidColor : iconColor),
          onPressed: () {
            if (!tributo.situacaoPagamentoMedico) {
              showModalBottomSheet(
                  context: context,
                  elevation: 32,
                  builder: (BuildContext bc) {
                    return TributoPagamentoAction(tributo: tributo);

                  });
            }
          },
        ),
      ],
    );
  }
}
