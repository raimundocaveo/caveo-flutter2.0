import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class ForceUpdateViewModelProtocol {
  void didTapUpdate();
}

class ForceUpdateView extends StatelessWidget {
  final ForceUpdateViewModelProtocol viewModel;

  const ForceUpdateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: Container(
        decoration: CaveoGradients.gradientBlue,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                SvgPicture.asset(Constants.icCaveoPath),
                const SizedBox(height: 40),
                const Spacer(flex: 2),
                Text(
                  l10n.forceUpdateHasUpdatePendingLabel,
                  style: AppFonts.golosTextSemiBold(24, AppColors.white),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.forceUpdateContinueUsingTheAppLabel,
                  style: AppFonts.golosTextMedium(16, AppColors.lightBlue),
                ),
                const SizedBox(height: 16),
                const Spacer(flex: 4),
                GradientButton(
                  onPressed: viewModel.didTapUpdate,
                  endColor: ApplicationColors.white,
                  startColor: ApplicationColors.white,
                  borderRadius: BorderRadius.circular(32),
                  child: Text(
                    l10n.forceUpdateToUpdateLabel,
                    style: AppFonts.golosTextSemiBold(
                      18,
                      AppColors.baseBlue01,
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
