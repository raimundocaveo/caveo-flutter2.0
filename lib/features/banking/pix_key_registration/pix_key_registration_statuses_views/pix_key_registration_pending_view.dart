import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../pix_key_registration_view.dart';

class PixKeyRegistrationPendingView extends StatelessWidget {
  final PixKeyRegistrationViewModelProtocol viewModel;

  const PixKeyRegistrationPendingView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Estamos registrando\n'
            'sua chave Pix! ⌛',
            style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
          ),

          const SizedBox(height: 20.0),
  
          Text(
            'Isso pode levar alguns minutos. Fique de\n'
            'olho nas nossas notificações e volte daqui a \n'
            'pouco. 😉 Te avisaremos quando estiver tudo\n'
            'pronto para concluir sua transferência',
            textAlign: TextAlign.start,
            style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
          ),
        ],
      ),
    );
  }
}
