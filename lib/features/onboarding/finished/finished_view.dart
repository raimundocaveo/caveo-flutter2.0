import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class FinishedViewModelProtocol {
  String get finishedMessage;

  void didTapCompletedForm();
}

class FinishedView extends StatelessWidget {
  final FinishedViewModelProtocol viewModel;

  const FinishedView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: Container(
        decoration: CaveoGradients.gradientBlue,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              SvgPicture.asset(Constants.icCaveoPath),
              const Spacer(flex: 3),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(Constants.icSmilePath),
                    const SizedBox(height: 32),
                    Text(
                      l10n.concludeLabel,
                      style: ApplicationTypography.poppinsSemiBold(
                        24,
                        ApplicationColors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      viewModel.finishedMessage,
                      style: ApplicationTypography.poppinsSemiBold(
                        16,
                        ApplicationColors.blueCircleAvatar,
                      ),
                    ),
                    const SizedBox(height: 80),
                    GradientButton(
                      onPressed: viewModel.didTapCompletedForm,
                      endColor: ApplicationColors.white,
                      borderRadius: BorderRadius.circular(32.0),
                      startColor: ApplicationColors.white,
                      child: Text(
                        l10n.iGotItEmojiLabel,
                        style: ApplicationTypography.poppinsSemiBold(
                          18,
                          ApplicationColors.baseBlue01,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
