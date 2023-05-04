import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../utils/string_utils.dart';

class ClienteButton extends StatelessWidget {
  final String nome;
  final String? descricao;
  final Function()? onPressed;

  const ClienteButton({super.key, this.nome = '', this.descricao, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return _buildClienteButton(context, nome, descricao: descricao);
  }

  Widget _buildClienteButton(BuildContext context, String nome, {String? descricao}) {
    return SizedBox(
      height: 45.0,
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Colors.black,
          padding: EdgeInsets.zero,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24.0,
          ),
          child: Row(
            children: [
              _buildIcon(context, nome),
              Expanded(child: _buildContent(context, nome: nome, descricao: descricao)),
              const Icon(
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

  Widget _buildContent(BuildContext context, {String? nome, String? descricao}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(nome!, context),
        if (descricao != null) const Spacer(),
        if (descricao != null) _buildSubtitle(descricao, context),
      ],
    );
  }

  Padding _buildLabel(String label, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(
        label,
        style: AppFonts.golosTextSemiBold(16, AppColors.waterGrey03),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(subtitle, style: AppFonts.golosTextRegular(13, AppColors.lightGrey01)),
    );
  }

  Container _buildIcon(BuildContext context, String nome) {
    return Container(
      width: 40.0,
      height: 40.0,
      decoration: BoxDecoration(color: ApplicationColors.backgroundColor, borderRadius: BorderRadius.circular(8.0)),
      child: Center(
        child: Text(
          StringUtils.getInitials(nome),
          style: AppFonts.golosTextSemiBold(14, AppColors.baseBlue02),
        ),
      ),
    );
  }
}
