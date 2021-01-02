import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/cnpj_info_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CNPJDetalhes extends StatelessWidget {
  final iconColor = Color(0xFF77869E);
  final iconSize = 20.0;
  final textColor = Color(0xFF707070);

  final CNPJInfo cnpjInfo;

  CNPJDetalhes({this.cnpjInfo});

  CNPJInfo get info {
    return cnpjInfo;
  }

  String get endereco {
    final linhas = [
      info?.logradouro ?? "",
      info?.numero ?? "",
      info?.bairro ?? "",
      info?.municipio ?? "",
    ];

    return linhas.join(", ");
  }

  Widget _buildNome(BuildContext context) {
    List<Widget> lines = [];

    if (cnpjInfo?.fantasia != null && cnpjInfo.fantasia.isNotEmpty) {
      lines.addAll([
        Text(cnpjInfo?.fantasia,
            style: Theme.of(context)
                .textTheme
                .bodyText1
                .copyWith(fontWeight: FontWeight.bold)),
        SizedBox(
          height: 4,
        ),
      ]);
    }

    lines.add(Text(cnpjInfo?.nome ?? "",
        style: Theme.of(context)
            .textTheme
            .caption
            .copyWith(fontWeight: FontWeight.bold, color: textColor)));

    return _buildRow(context,
        icon: Icon(
          CaveoIcons.clientes,
          color: iconColor,
          size: iconSize,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: lines,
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
          endereco,
          textAlign: TextAlign.left,
          style: TextStyle(color: textColor),
        ));
  }

  Widget _buildSituacao(BuildContext context) {
    if (info == null) return Container();

    String situacaoTexto = info.isAtivo ? "Ativo" : "Inativo";
    Color situacaoCor = info.isAtivo ? Color(0xFF12C869) : Color(0xFFF24750);

    return _buildRow(context,
        icon: Icon(
          CaveoIcons.archive_checked,
          color: iconColor,
          size: iconSize,
        ),
        child: Row(
          children: [
            Text(
              "Situação: ",
              style: TextStyle(color: textColor),
            ),
            Text(
              situacaoTexto,
              style: TextStyle(color: situacaoCor),
            )
          ],
        ));
  }

  Widget _buildAtividades(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildAtividadePrincipal(context),
        _buildAtividadeSecundarias(context),
      ],
    );
  }

  Widget _buildAtividadePrincipal(BuildContext context) {
    Atividade atividade = info?.atividadePrincipal;

    final text = Text(atividade?.text ?? "",
        style: Theme.of(context).textTheme.bodyText1);

    return _buildRow(context,
        icon: Icon(
          CaveoIcons.particular,
          color: iconColor,
          size: iconSize,
        ),
        child: text);
  }

  Widget _buildAtividadeSecundarias(BuildContext context) {
    List<Atividade> atividades = info?.atividadesSecundarias;
    List<Widget> elements = [];

    atividades?.forEach((atividade) {
      elements.add(_buildAtividadeSecundariaRow(context, atividade));
    });

    return Column(children: elements);
  }

  Widget _buildAtividadeSecundariaRow(
      BuildContext context, Atividade atividade) {
    return _buildRow(context,
        icon: Icon(
          Icons.circle,
          color: iconColor,
          size: 7,
        ),
        child: Text(atividade.text,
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
