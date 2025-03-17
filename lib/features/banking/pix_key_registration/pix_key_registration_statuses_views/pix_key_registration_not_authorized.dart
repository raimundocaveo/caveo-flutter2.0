import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../pix_key_registration_view.dart';

class PixKeyRegistrationNotAuthorizedView extends StatelessWidget {
  final PixKeyRegistrationViewModelProtocol viewModel;
  
  const PixKeyRegistrationNotAuthorizedView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Verificação de identidade necessária',
            textAlign: TextAlign.start,
            style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
          ),

          const SizedBox(height: 20.0),

          Column(
            children: [
              Text(
                'Para garantir a segurança da sua conta,\n'
                'precisamos verificar a sua chave PIX.',
                textAlign: TextAlign.start,
                style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
