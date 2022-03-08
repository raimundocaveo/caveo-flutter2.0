import 'package:flutter/material.dart';

import '../../../icons/caveo_icons_icons.dart';
import '../../../models/fatura_model.dart';
import '../../../utils/app_text_styles.dart';

class FaturaResumoHeader extends StatelessWidget {
  final Fatura fatura;
  final Widget child;

  const FaturaResumoHeader({Key key, this.fatura, this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (fatura == null) return Container();

    List<Widget> sections = [];

    if(child != null) {
      sections.add(child);
    }

    if (fatura.cliente != null) {
      sections.add(_buildCliente(context));
    }

    if (fatura.servicos != null && fatura.servicosLength > 0) {
      sections.add(_buildTitle(context));
    }

    if (fatura.valorServicos != null && fatura.valorServicos > 0) {
      sections.add(_buildValor(context));
    }

    return Column(
      children: sections,
    );
  }

  Widget _buildTitle(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.caption;
    return Row(
      children: [
        Icon(
          CaveoIcons.clientes,
          color: textStyle.color,
          size: 18,
        ),
        SizedBox(
          width: 4,
        ),
        Text(
          fatura.cliente.nome,
          style: textStyle,
        ),
        Spacer(),
        Text(
          "Serviços ${fatura.servicosLength}",
          style: textStyle,
        ),
      ],
    );
  }

  Widget _buildCliente(BuildContext context) {
    final textStyle = TextStyles.label;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            CaveoIcons.conta,
            color: textStyle.color,
            size: 18,
          ),
          SizedBox(
            width: 4,
          ),
          Text(
            fatura.cliente.nome,
            style: textStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildValor(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.caption;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Icon(
            CaveoIcons.money,
            color: textStyle.color,
            size: 18,
          ),
          SizedBox(
            width: 4,
          ),
          Text(
            fatura.valorServicosFormatado,
            style: textStyle,
          ),
        ],
      ),
    );
  }
}
