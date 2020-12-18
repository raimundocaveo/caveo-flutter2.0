import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CNPJDetalhes extends StatelessWidget {
  final iconColor = Color(0xFF77869E);
  final iconSize = 20.0;
  final textColor = Color(0xFF707070);

  Widget _buildNome(BuildContext context) {
    return _buildRow(context,
        icon: Icon(
          CaveoIcons.clientes,
          color: iconColor,
          size: iconSize,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Mario Empresa",
                style: Theme.of(context)
                    .textTheme
                    .bodyText1
                    .copyWith(fontWeight: FontWeight.bold)),
            SizedBox(
              height: 4,
            ),
            Text("Clininca Moreira de Fortaleza LTDA",
                style: Theme.of(context)
                    .textTheme
                    .caption
                    .copyWith(fontWeight: FontWeight.bold, color: textColor))
          ],
        ));
  }

  Widget _buildRow(BuildContext context, {Widget icon, Widget child}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          child: Padding(
            padding: EdgeInsets.all(8),
            child: icon,
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8),
            child: child,
          ),
        )
      ],
    );
  }

  Widget _buildEndereco(BuildContext context) {
    return _buildRow(context,
        icon: Icon(
          CaveoIcons.pin,
          color: iconColor,
          size: iconSize,
        ),
        child: Text(
          "Av. Sargento Herminio, 1662, Monte Castro, Fortaleza",
          textAlign: TextAlign.left,
          style: TextStyle(color: textColor),
        ));
  }

  Widget _buildSituacao(BuildContext context) {
    return _buildRow(context,
        icon: Icon(
          CaveoIcons.archive,
          color: iconColor,
          size: iconSize,
        ),
        child: Row(
          children: [
            Text("Situação: ",style: TextStyle(color: textColor),),
            Text("Ativo",style: TextStyle(color: Color(0xFF12C869)),)
          ],
        ));
  }

  Widget _buildAtividades(BuildContext context) {
    return Column(
      children: [
        _buildAtividadePrincipal(context),
        _buildAtividadeSecundarias(context),
      ],
    );
  }

  Widget _buildAtividadePrincipal(BuildContext context) {
    final text = Text(
        "Atividades de atendimento em pronto-socorro e unidades hospitalares para atendimento a urgências",
        style: Theme.of(context).textTheme.bodyText1);

    return _buildRow(context,
        icon: Icon(
          CaveoIcons.particular,
          color: iconColor,
          size: iconSize,
        ),
        child: Column(
          children: [text],
        ));
  }

  Widget _buildAtividadeSecundarias(BuildContext context) {
    return Column(
      children: List.generate(7,
          (index) => _buildAtividadeSecundariaRow(context, "Atividade $index")),
    );
  }

  Widget _buildAtividadeSecundariaRow(BuildContext context, String atividade) {
    return _buildRow(context,
        icon: Icon(
          Icons.circle,
          color: iconColor,
          size: 7,
        ),
        child: Text(atividade,
            style: Theme.of(context)
                .textTheme
                .caption
                .copyWith(color: textColor)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildNome(context),
        Divider(),
        _buildAtividades(context),
        Divider(),
        _buildEndereco(context),
        Divider(),
        _buildSituacao(context),
      ],
    );
  }
}
