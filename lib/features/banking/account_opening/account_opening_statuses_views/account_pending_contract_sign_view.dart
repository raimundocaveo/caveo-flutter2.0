import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../account_opening_view.dart';

class AccountPendingContractSignView extends StatelessWidget {
  final AccountOpeningViewModelProtocol viewModel;

  const AccountPendingContractSignView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SvgViewer(
            assetPath: Constants.icDocumentPath,
            width: 124,
            height: 124,
            color: AppColors.blueHight,
          ),

          const SizedBox(height: 32.0),

          Text(
            'Aguardando assinatura do contrato',
            textAlign: TextAlign.center,
            style: AppFonts.golosTextSemiBold(14, AppColors.baseGrey),
          ),

          const SizedBox(height: 12.0),

          Column(
            children: [
              Text(
                'Para iniciar a abertura da sua conta',
                textAlign: TextAlign.center,
                style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              ),
              const SizedBox(height: 8.0),
              Text(
                'é necessário o aceite do contrato',
                textAlign: TextAlign.center,
                style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
