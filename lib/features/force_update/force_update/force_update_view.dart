import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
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
                const SizedBox(height: 64),
                Text(
                  l10n.forceUpdateHasUpdatePendingLabel,
                  style: Tokens.typography.display01SemiBold
                      .copyWith(color: Tokens.colors.neutralLight.s500),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.forceUpdateContinueUsingTheAppLabel,
                  style: Tokens.typography.paragraph01Regular
                      .copyWith(color: Tokens.colors.darkBackground.s100),
                ),
                const SizedBox(height: 16),
                const Spacer(flex: 4),
                // GradientButton(
                //   onPressed: viewModel.didTapUpdate,
                //   endColor: ApplicationColors.white,
                //   startColor: ApplicationColors.white,
                //   borderRadius: BorderRadius.circular(32),
                //   child: Text(
                //     l10n.forceUpdateToUpdateLabel,
                //     style: AppFonts.golosTextSemiBold(
                //       18,
                //       AppColors.baseBlue01,
                //     ),
                //   ),
                // ),
                ButtonWidget(
                  onPressed: viewModel.didTapUpdate,
                  text: l10n.forceUpdateToUpdateLabel,
                  variant: ButtonVariant.secondary,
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
