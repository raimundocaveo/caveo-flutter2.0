import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../onboarding_banking_view_model.dart';

class AccountPending extends StatelessWidget {
  final OnboardingBankingViewModel viewModel;

  const AccountPending({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(25),
            children: [
              Text(
                'Sua conta está em análise! 🛠️',
                style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
              ),

              const SizedBox(height: 20),

              Text(
                'Estamos revisando as suas informações! Iremos '
                'te atualizar sobre tudo por aqui, fique de olho. '
                'Esta etapa pode levar até 04 dias úteis.',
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
