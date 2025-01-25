import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../account_opening_view.dart';

class AccountActiveView extends StatelessWidget {
  final AccountOpeningViewModelProtocol viewModel;

  const AccountActiveView({ super.key, required this.viewModel });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SvgViewer(
            assetPath: Constants.icCheckPagePath,
            width: 124,
            height: 124,
            color: AppColors.blueHight,
          ),

          const SizedBox(height: 32.0),

          Text(
            'Sua identidade foi verificada com sucesso!',
            textAlign: TextAlign.center,
            style: AppFonts.golosTextSemiBold(14, AppColors.baseGrey),
          ),

          const SizedBox(height: 12.0),

          Text(
            'Agora você pode continuar com a sua conta.',
            textAlign: TextAlign.center,
            style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
          ),
        ],
      ),
    );
  }
}
