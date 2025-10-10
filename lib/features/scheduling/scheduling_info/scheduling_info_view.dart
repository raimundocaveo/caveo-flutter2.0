import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/components/portrait_video_player.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class SchedulingInfoViewModelProtocol {
  String get videoLink;

  void didTapNext();
}

class SchedulingInfoView extends StatelessWidget {
  final SchedulingInfoViewModelProtocol viewModel;

  const SchedulingInfoView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      backgroundColor: Tokens.colors.darkBackground.s500,
      body: DefaultScrollView(
        child: GradientBackground(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  const SizedBox(height: 20),
                  SvgPicture.asset(Constants.icCaveoPath),
                  const Spacer(),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.schedulingInfoLabel,
                          style: Tokens.typography.paragraph01Medium
                              .copyWith(color: Tokens.colors.brandWhite.s50)),
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Center(
                          child: PortraitVideoPlayer(
                            videoLink: viewModel.videoLink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ButtonWidget(
                    text: l10n.defaultContinueInputTitle,
                    onPressed: viewModel.didTapNext,
                    variant: ButtonVariant.secondary,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
