import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../pix_claim_view_model.dart';

class PixClaimPending extends StatelessWidget {
  final PixClaimViewModel viewModel;

  const PixClaimPending({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 30),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'Estamos aguardando sua\n'
            'chave Pix.',
            style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'Estamos aguardando o processo de\n'
            'portabilidade ser concluído, assim que sua\n'
            'chave PIX estiver registrada te avisaremos',
            style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 20),

        Divider(
          color: AppColors.baseGrey.withAlpha((0.3 * 255).toInt()),
          thickness: 0.3,
        ),

        const SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'Siga o passo a passo para\n'
            'fazer a portabilidade de Pix.',
            style: AppFonts.golosTextMedium(18, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            '1. Acesse seu banco atual',
            style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 6),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'Acesse a conta em que seu CNPJ está cadastrado como chave Pix.',
            style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            '2. Localize as suas chaves',
            style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 6),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'No app do banco, há uma aba onde estão as suas chaves registradas.',
            style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            '3. Autorize a mudança',
            style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
          )
        ),

        const SizedBox(height: 6),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Text(
            'Depois, é só autorizar a solicitação de portabilidade para outra instituição.',
            style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
          )
        ),
      ],
   );
  }
}
