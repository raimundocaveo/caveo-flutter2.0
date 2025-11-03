import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../icons/caveo_icons_icons.dart';
import '../models/cep_info_model.dart';

class CEPDetalhes extends StatelessWidget {
  final Color iconColor = const Color(0xFF77869E);
  final double iconSize = 20.0;
  final Color textColor = const Color(0xFF707070);
  final CEPInfo cepInfo;

  const CEPDetalhes({super.key, required this.cepInfo});

  CEPInfo get info {
    return cepInfo;
  }

  String get endereco {
    final linhas = [
      info.tipoLogradouro ?? '',
      info.nomeLogradouro ?? '',
      info.nomeLocalidade ?? '',
      info.bairro ?? '',
    ];

    return linhas.join(', ');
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
        CaveoIcons.clientes,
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [_buildEndereco(context)],
    );
  }
}
