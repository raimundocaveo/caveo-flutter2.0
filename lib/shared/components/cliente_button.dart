import 'package:flutter/material.dart';

import '../../support/styles/colors/application_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/string_utils.dart';

class ClienteButton extends StatelessWidget {
  final String nome;
  final String descricao;
  final Function onPressed;

  const ClienteButton({this.nome = '', this.descricao, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return _buildClienteButton(context, nome, descricao: descricao);
  }

  Container _buildClienteButton(BuildContext context, String nome, {String descricao}) {
    return Container(
      height: 45.0,
      child: TextButton(
        style: TextButton.styleFrom(
          primary: Colors.black,
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24.0,
          ),
          child: Row(
            children: [
              _buildIcon(context, nome),
              Expanded(child: _buildContent(context, nome: nome, descricao: descricao)),
              Icon(
                Icons.chevron_right,
                size: 24.0,
                color: Colors.black26,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, {String nome, String descricao}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(nome, context),
        if (descricao != null) Spacer(),
        if (descricao != null) _buildSubtitle(descricao, context),
      ],
    );
  }

  Padding _buildLabel(String label, BuildContext context, {TextStyle textStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(
        label,
        style: TextStyles.cardButtonLabelText,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context, {TextStyle textStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(subtitle, style: TextStyles.cardButtonSubtitleText),
    );
  }

  Container _buildIcon(BuildContext context, String nome) {
    return Container(
      width: 40.0,
      height: 40.0,
      child: Center(
        child: Text(
          StringUtils.getInitials(nome),
          style: TextStyles.mesIcon,
        ),
      ),
      decoration: BoxDecoration(color: ApplicationColors.backgroundColor, borderRadius: BorderRadius.circular(8.0)),
    );
  }
}
