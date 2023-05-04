import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../models/servico_model.dart';
import '../../utils/string_utils.dart';

class ServicoItemList extends StatelessWidget {
  final Servico servico;
  final Function() onPressed;

  const ServicoItemList({super.key, required this.servico, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.green,
      height: 65.0,
      margin: const EdgeInsets.symmetric(vertical: 2.0),
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Colors.black,
        ),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 4.0,
          ),
          child: Row(
            children: [
              _buildIcon(context),
              _buildContent(context),
              const Spacer(),
              _buildTrailing(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    return Icon(
      servico.isFaturado! ? Icons.check_circle : Icons.query_builder,
      size: 24.0,
      color: servico.isFaturado! ? Colors.green : Colors.black12,
    );
  }

  Widget _buildContent(BuildContext context) {
    final subtitle = [
      if (servico.tipo != null) servico.tipo!.description,
      if (servico.subtipo != null) servico.subtipo!.description,
      if (servico.cliente != null) StringUtils.getTheFirstTwoWordsOfASentence(servico.cliente!.name!, 2),
    ].where((element) => element != null).join(' - ');

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(servico.dataFormatada, context),
        const Spacer(),
        _buildSubtitle(subtitle, context),
      ],
    );
  }

  Padding _buildLabel(String label, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(label, overflow: TextOverflow.ellipsis, style: AppFonts.golosTextSemiBold(16, AppColors.waterGrey03)),
    );
  }

  Padding _buildSubtitle(String subtitle, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child:
          Text(subtitle, overflow: TextOverflow.ellipsis, style: AppFonts.golosTextRegular(13, AppColors.lightGrey01)),
    );
  }

  Widget _buildTrailing(BuildContext context) {
    return const Icon(
      Icons.chevron_right,
      size: 24.0,
      color: Colors.black26,
    );
  }
}
