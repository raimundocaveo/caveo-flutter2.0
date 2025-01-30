import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../account_opening_view.dart';

class AccountPendingFaceRecognitionView extends StatelessWidget {
  final AccountOpeningViewModelProtocol viewModel;

  const AccountPendingFaceRecognitionView({ super.key, required this.viewModel });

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
            'Verificação de identidade necessária',
            textAlign: TextAlign.center,
            style: AppFonts.golosTextSemiBold(14, AppColors.baseGrey),
          ),

          const SizedBox(height: 12.0),

          Column(
            children: [
              Text(
                'Para garantir a segurança da sua conta,',
                textAlign: TextAlign.center,
                style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              ),
              const SizedBox(height: 8.0),
              Text(
                'precisamos realizar uma verificação facial rápida.',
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
