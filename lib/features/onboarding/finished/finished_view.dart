import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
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
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
        body: Container(
      decoration: CaveoGradients.gradientBlue,
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),
              SvgPicture.asset(Constants.icCaveoPath),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(Constants.icSmilePath),
                    const SizedBox(height: 32),
                    Text(
                      l10n.concludeLabel,
                      style: AppFonts.golosTextSemiBold(
                        24,
                        AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      viewModel.finishedMessage,
                      style: AppFonts.golosTextSemiBold(
                        16,
                        AppColors.blueCircleAvatar,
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
                        style: AppFonts.golosTextSemiBold(
                          18,
                          AppColors.baseBlue01,
                        ),
                      ),
                      sizeButtonHeight: textScale > 1 ? textScale * 65 : null,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    ));
  }
}
