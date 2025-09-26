import 'package:flutter/material.dart';

import '../icons/caveo_icons_icons.dart';
import '../models/cep_info_model.dart';

class CEPDetalhes extends StatelessWidget {
  static const Color _iconColor = Color(0xFF77869E);
  static const double _iconSize = 20.0;
  static const Color _textColor = Color(0xFF707070);
  
  final CEPInfo cepInfo; // Tornado final

  const CEPDetalhes({
    super.key, 
    required this.cepInfo,
  });

  CEPInfo get info => cepInfo;

  String get endereco {
    final linhas = [
      info.tipoLogradouro ?? '',
      info.nomeLogradouro ?? '',
      info.nomeLocalidade ?? '',
      info.bairro ?? '',
    ].where((linha) => linha.isNotEmpty); // Filtra strings vazias

    return linhas.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [_buildEndereco()],
    );
  }

  Widget _buildEndereco() {
    return _buildRow(
      icon: const Icon(
        CaveoIcons.clientes,
        color: _iconColor,
        size: _iconSize,
      ),
      child: Text(
        endereco,
        textAlign: TextAlign.left,
        style: const TextStyle(color: _textColor),
      ),
    );
  }

  Widget _buildRow({Widget? icon, Widget? child}) {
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
        ),
      ],
    );
  }
}
