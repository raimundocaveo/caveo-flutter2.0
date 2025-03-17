import 'package:flutter/material.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../home/home_factory.dart';
import '../components/list_banking_onboarding_item.dart';
import '../onboarding_banking_view_model.dart';

class AccountPendingUser extends StatelessWidget {
  final OnboardingBankingViewModel viewModel;

  const AccountPendingUser({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(25),
            children: [
              Text(
                'Novidade: você já pode abrir sua Conta PJ Inteligente da Caveo! 🎉',
                style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
              ),

              const SizedBox(height: 20),

              Text(
                'Abra a conta bancária PJ da sua empresa aqui no '
                'app e tenha a experiência completa de receber e '
                'cuidar do seu dinheiro em um só lugar.',
                style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
              ),

              const SizedBox(height: 25),

              const ListBankingOnboardingItem(
                title: 'Realize e receba transferências',
                description: 'Você recebe o pagamento das suas Notas Fiscais por aqui e transfere o dinheiro para a sua conta de pessoa física de forma fácil e gratuita.',
                icon: Constants.icAddressPath,
                borderColor: AppColors.greenLight,
              ),

              const SizedBox(height: 24),

              const ListBankingOnboardingItem(
                title: 'Pague seus impostos',
                description: 'Facilite a sua rotina e pague seus impostos diretamente pelo app Caveo.',
                icon: Constants.icAddressPath,
                borderColor: AppColors.greenLight,
              ),

              const SizedBox(height: 24),

              const ListBankingOnboardingItem(
                title: 'Controle seu dinheiro',
                description: 'Aqui você acompanha seu faturamento e os impostos previstos ao longo do mês.',
                icon: Constants.icAddressPath,
                borderColor: AppColors.greenLight,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              RoundedButton(
                onPressed: () => viewModel.startAccountOpening(context),
                label: 'Iniciar abertura da Conta PJ',
                loading: viewModel.isAccountOpeningLoading,
                disabled: viewModel.isAccountOpeningLoading,
              ),
              const SizedBox(height: 8),
              RoundedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, HomeFactory.route),
                label: 'Não quero abrir minha conta agora',
                flatColor: AppColors.transparent,
                flatTextColor: AppColors.green,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
