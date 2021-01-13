import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/fatura_model.dart';
import 'package:flutter/material.dart';

class FaturaResumoHeader extends StatelessWidget {
  final Fatura fatura;

  const FaturaResumoHeader({Key key, this.fatura}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (fatura == null) return Container();

    List<Widget> sections = [_buildTitle(context)];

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
