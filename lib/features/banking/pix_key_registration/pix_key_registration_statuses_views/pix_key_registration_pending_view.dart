import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import '../pix_key_registration_view.dart';

class PixKeyRegistrationPendingView extends StatelessWidget {
  final PixKeyRegistrationViewModelProtocol viewModel;

  const PixKeyRegistrationPendingView({super.key, required this.viewModel});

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
            'Estamos verificando sua chave pix.',
            textAlign: TextAlign.center,
            style: AppFonts.golosTextSemiBold(14, AppColors.baseGrey),
          ),

          const SizedBox(height: 12.0),
  
          Column(
            children: [
              Text(
                'Esse processo pode levar algum tempo.',
                textAlign: TextAlign.center,
                style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Por favor, aguarde um momento.',
                textAlign: TextAlign.center,
                style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
              ),
            ],
          ),

          const SizedBox(height: 48.0),

          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.blueHight),
          ),    
        ],
      ),
    );
  }
}
