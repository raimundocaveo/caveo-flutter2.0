import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class SchedulingDoneViewModelProtocol {
  void didTapFinalize();
}

class SchedulingDoneView extends StatelessWidget {
  final SchedulingDoneViewModelProtocol viewModel;

  const SchedulingDoneView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      backgroundColor: Tokens.colors.darkBackground.s500,
      body: GradientBackground(
        child: DefaultScrollView(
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
                      const Icon(Icons.schedule,
                          size: 52, color: AppColors.green),
                      const SizedBox(height: 32),
                      Text(l10n.schedulingDoneThanksLabel,
                          style: Tokens.typography.display01Regular.copyWith(
                            color: Tokens.colors.neutralLight.s500,
                          )),
                      const SizedBox(height: 26),
                      Text(
                        l10n.schedulingDoneAwaitingDoctorLabel,
                        textAlign: TextAlign.left,
                        style: Tokens.typography.heading02Medium
                            .copyWith(color: Tokens.colors.neutralLight.s600),
                      ),
                      const SizedBox(height: 100),
                      ButtonWidget(
                          text: l10n.defaultFinishedInputTitle,
                          onPressed: viewModel.didTapFinalize),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
