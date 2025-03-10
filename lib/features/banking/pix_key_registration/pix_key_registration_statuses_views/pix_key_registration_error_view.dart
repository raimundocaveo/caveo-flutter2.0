import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../pix_key_registration_view.dart';

class PixKeyRegistrationErrorView extends StatelessWidget {
  final PixKeyRegistrationViewModelProtocol viewModel;
  
  const PixKeyRegistrationErrorView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ops, houve um erro ao\n'
            'cadastrar sua chave Pix.',
            style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
          ),

          const SizedBox(height: 20.0),
  
          Text(
            'Não conseguimos cadastrar a chave\n'
            'escolhida. Tente novamente ou registre \n'
            'outra chave.',
            textAlign: TextAlign.start,
            style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
          ),
        ],
      ),
    );
  }
}
