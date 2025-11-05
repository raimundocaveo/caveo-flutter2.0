import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../onboarding_banking_view_model.dart';

class AccountError extends StatelessWidget {
  final OnboardingBankingViewModel viewModel;

  const AccountError({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(25, 25, 40, 25),
            children: [
              Text(
                'Houve um erro ao abrir '
                'sua conta...',
                style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
              ),

              const SizedBox(height: 20),

              Text(
                'Mas não se preocupe! Nosso time está '
                'analisando para saber o que aconteceu e ' 
                'entrará em contato com você em até 24 horas '
                'para liberar seu acesso à conta.',
                style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(25),
          child: RoundedButton(
            onPressed: () => context.pop(),
            label: 'Voltar para o início',
          ),
        ),
      ],
    );
  }
}
