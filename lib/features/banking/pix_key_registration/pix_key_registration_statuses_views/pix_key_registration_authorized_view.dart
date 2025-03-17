import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../pix_key_registration_view.dart';

class PixKeyRegistrationAuthorizedView extends StatelessWidget {
  final PixKeyRegistrationViewModelProtocol viewModel;

  const PixKeyRegistrationAuthorizedView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Chave Pix registrada com\n'
            'sucesso! 🎉',
            textAlign: TextAlign.start,
            style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
          ),

          const SizedBox(height: 12.0),

          Text(
            'Agora você já pode realizar transferências\n'
            'para sua conta.',
            textAlign: TextAlign.start,
            style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
          ),
        ],
      ),
    );
  }
}
