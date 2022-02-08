import 'package:caveo/shared/icons/caveo_icons_icons.dart';
import 'package:caveo/shared/models/cep_info_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CEPDetalhes extends StatelessWidget {
  final iconColor = Color(0xFF77869E);
  final iconSize = 20.0;
  final textColor = Color(0xFF707070);

  final CEPInfo cepInfo;

  CEPDetalhes({this.cepInfo});

  CEPInfo get info {
    return cepInfo;
  }

  String get endereco {
    final linhas = [
      info?.tipoLogradouro ?? "",
      info?.nomeLogradouro ?? "",
      info?.nomeLocalidade ?? "",
      info?.bairro ?? "",
    ];

    return linhas.join(", ");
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
          CaveoIcons.clientes,
          color: iconColor,
          size: iconSize,
        ),
        child: Text(
          endereco,
          textAlign: TextAlign.left,
          style: TextStyle(color: textColor),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildEndereco(context)
      ],
    );
  }
}
