import 'package:flutter/material.dart';

import '../../../../config/router/routes/banking_routes.dart';
import '../../../../shared/components/rounded_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../onboarding_banking/components/list_banking_onboarding_item.dart';
import '../pix_claim_view_model.dart';

class PixClaimNotInitialized extends StatelessWidget {
  final PixClaimViewModel viewModel;
  final BuildContext mainScreenContext;

  const PixClaimNotInitialized({super.key, required this.viewModel, required this.mainScreenContext});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(25),
            children: [
              Text(
                'Chegou a hora de trazer sua\n'
                'chave PIX para sua nova conta',
                style: AppFonts.golosTextMedium(20, AppColors.baseGrey),
              ),

              const SizedBox(height: 20),

              Text(
                'Descobrimos que seu CNPJ já está registrado\n'
                'em outro banco como chave PIX, o que acha de\n'
                'trazer ele para sua conta?',
                style: AppFonts.golosTextRegular(14, AppColors.baseGrey),
              ),

              const SizedBox(height: 30),

              const ListBankingOnboardingItem(
                title: '12.420.245/0001-57',
                description: 'Vamos iniciar o processo para trazer sua chave PIX para sua nova conta inteligente da Caveo',
                icon: Constants.icAddressPath,
                borderColor: AppColors.blueHight,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              RoundedButton(
                onPressed: () => viewModel.startPixClaim(mainScreenContext),
                label: 'Trazer minha chave',
                disabled: viewModel.isClaimPixLoading,
                loading: viewModel.isClaimPixLoading,
              ),
              const SizedBox(height: 8),
              RoundedButton(
                onPressed: () => const AccountDetailsRoute().pushReplacement(context),
                label: 'Não desejo usar minha chave agora',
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
