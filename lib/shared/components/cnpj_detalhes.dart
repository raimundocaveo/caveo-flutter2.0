import 'package:flutter/material.dart';

import '../icons/caveo_icons_icons.dart';
import '../models/cnpj_info_model.dart';

class CNPJDetalhes extends StatelessWidget {
  final iconColor = const Color(0xFF77869E);
  final iconSize = 20.0;
  final textColor = const Color(0xFF707070);

  final CNPJInfo cnpjInfo;

  const CNPJDetalhes({super.key, required this.cnpjInfo});

  CNPJInfo get info {
    return cnpjInfo;
  }

  String get endereco {
    final linhas = [
      info.logradouro ?? '',
      info.numero ?? '',
      info.bairro ?? '',
      info.municipio ?? '',
    ];

    return linhas.join(', ');
  }

  Widget _buildNome(BuildContext context) {
    final lines = <Widget>[];

    if (cnpjInfo.fantasia != null && cnpjInfo.fantasia!.isNotEmpty) {
      lines.addAll(
        [
          Text(cnpjInfo.fantasia!,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium!
                  .copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(
            height: 4,
          ),
        ],
      );
    }

    lines.add(Text(cnpjInfo.nome ?? '',
        style: Theme.of(context)
            .textTheme
            .bodySmall!
            .copyWith(fontWeight: FontWeight.bold, color: textColor)));

    return _buildRow(
      context,
      icon: Icon(
        CaveoIcons.clientes,
        color: iconColor,
        size: iconSize,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: lines,
      ),
    );
  }

  Widget _buildRow(BuildContext context, {Widget? icon, Widget? child}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 36,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: icon,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: child,
          ),
        )
      ],
    );
  }

  Widget _buildEndereco(BuildContext context) {
    return _buildRow(
      context,
      icon: Icon(
        CaveoIcons.pin,
        color: iconColor,
        size: iconSize,
      ),
      child: Text(
        endereco,
        textAlign: TextAlign.left,
        style: TextStyle(color: textColor),
      ),
    );
  }

  Widget _buildSituacao(BuildContext context) {
    if (info == null) return Container();

    final situacaoTexto = info.isAtivo ? 'Ativo' : 'Inativo';
    final situacaoCor =
        info.isAtivo ? const Color(0xFF12C869) : const Color(0xFFF24750);

    return _buildRow(context,
        icon: Icon(
          CaveoIcons.archiveChecked,
          color: iconColor,
          size: iconSize,
        ),
        child: Row(
          children: [
            Text(
              'Situação: ',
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
      children: [
        _buildAtividadePrincipal(context),
        _buildAtividadeSecundarias(context),
      ],
    );
  }

  Widget _buildAtividadePrincipal(BuildContext context) {
    final atividade = info.atividadePrincipal!;

    final text = Text(atividade.text ?? '',
        style: Theme.of(context).textTheme.bodyMedium);

    return _buildRow(
      context,
      icon: Icon(
        CaveoIcons.particular,
        color: iconColor,
        size: iconSize,
      ),
      child: text,
    );
  }

  Widget _buildAtividadeSecundarias(BuildContext context) {
    final atividades = info.atividadesSecundarias!;
    final elements = <Widget>[];

    for (var atividade in atividades) {
      elements.add(_buildAtividadeSecundariaRow(context, atividade));
    }

    return Column(children: elements);
  }

  Widget _buildAtividadeSecundariaRow(
      BuildContext context, Atividade atividade) {
    return _buildRow(
      context,
      icon: Icon(
        Icons.circle,
        color: iconColor,
        size: 7,
      ),
      child: Text(
        atividade.text!,
        style:
            Theme.of(context).textTheme.bodySmall!.copyWith(color: textColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildNome(context),
        const Divider(),
        _buildAtividades(context),
        const Divider(),
        _buildEndereco(context),
        const Divider(),
        _buildSituacao(context),
      ],
    );
  }
}
