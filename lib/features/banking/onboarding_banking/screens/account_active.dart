import 'package:flutter/material.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../components/list_banking_onboarding_item.dart';
import '../onboarding_banking_view_model.dart';

class AccountActive extends StatelessWidget {
  final OnboardingBankingViewModel viewModel;

  const AccountActive({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(25),
            children: [
              Text(
                'Oba, sua conta foi aberta! 🎉 ',
                style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
              ),

              const SizedBox(height: 20),

              Text(
                'Agora você pode receber e gerir seu dinheiro em '
                'um único lugar e aproveitar todas as '
                'funcionalidades da Conta PJ Inteligente.',
                style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
              ),

              const SizedBox(height: 25),

              const ListBankingOnboardingItem(
                title: 'Realizar e receber transferências',
                description: 'Receba o pagamento das suas notas por aqui e transfira o dinheiro para a sua conta de pessoa física de forma fácil e gratuita.',
                icon: Constants.icAddressPath,
                borderColor: AppColors.greenLight,
              ),

              const SizedBox(height: 24),

              const ListBankingOnboardingItem(
                title: 'Pague seus impostos',
                description: 'Facilite a sua rotina e pague seus impostos diretamente pelo app.',
                icon: Constants.icAddressPath,
                borderColor: AppColors.greenLight,
              ),

              const SizedBox(height: 24),

              const ListBankingOnboardingItem(
                title: 'Controle seu dinheiro',
                description: 'Acompanhe seu faturamento e impostos ao longo do mês e se planeje melhor.',
                icon: Constants.icAddressPath,
                borderColor: AppColors.greenLight,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(25),
          child: RoundedButton(
            onPressed: () => viewModel.onActiveAccountPressed(context),
            label: 'Avançar',
          ),
        ),
      ],
    );
  }
}
