import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class SchedulingHomeViewModelProtocol {
  String get username;
  void didTapNext();
}

class SchedulingHomeView extends StatelessWidget {
  final SchedulingHomeViewModelProtocol viewModel;

  const SchedulingHomeView({super.key, required this.viewModel});
  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      backgroundColor: Tokens.colors.darkBackground.s500,
      body: GradientBackground(
        child: DefaultScrollView(
          child: Container(
            decoration: BoxDecoration(color: Tokens.colors.darkBackground.s500),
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
                        Text(
                          l10n.defaultHelloLabel(viewModel.username),
                          style:
                              AppFonts.golosTextSemiBold(24, AppColors.white),
                        ),
                        const SizedBox(height: 26),
                        Text(
                          l10n.schedulingHomeAwaitingDocumentationLabel,
                          textAlign: TextAlign.left,
                          style: AppFonts.golosTextSemiBold(
                              16, AppColors.blueCircleAvatar),
                        ),
                        const SizedBox(height: 100),
                        RoundedButton(
                          flatColor: AppColors.waterGrey,
                          onPressed: viewModel.didTapNext,
                          label: l10n.defaultContinueInputTitle,
                          flatTextColor: AppColors.baseBlue03,
                          textStyle: AppFonts.golosTextSemiBold(
                              18, AppColors.baseBlue03),
                          height: textScale > 1 ? textScale * 20 : null,
                        ),
                        const SizedBox(height: 80),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
