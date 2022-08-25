import 'package:flutter/material.dart';

import '../../../support/styles/application_typography.dart';
import '../../components/card_button.dart';
import '../../icons/caveo_icons_icons.dart';
import '../../models/tributo_model.dart';
import 'tributo_pagamento.dart';
import 'tributo_review.dart';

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
        labelText: 'R\$ ${tributo.value}',
        subtitleText: tributo.issuer,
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
          Text(tributo?.month, style: ApplicationTypography.mesIcon),
          Text(tributo?.year, style: ApplicationTypography.mesIcon),
        ],
      ),
    );
  }

  void goToDetails(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => TributoReview(tributo: tributo)));
  }

  Widget _buildActions(BuildContext context) {
    const iconColor = Color(0xFFBBC0C8);
    const paidColor = Color(0xFF12C869);
    return Row(
      children: [
        IconButton(
          icon: const Icon(CaveoIcons.archive_text, color: iconColor),
          onPressed: () {
            goToDetails(context);
          },
        ),
        IconButton(
          icon: Icon(tributo.isEnterprisePaymentVerified ? CaveoIcons.checked : CaveoIcons.check_empty,
              color: tributo.isEnterprisePaymentVerified ? paidColor : iconColor),
          onPressed: () {
            if (!tributo.isEnterprisePaymentVerified) {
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
