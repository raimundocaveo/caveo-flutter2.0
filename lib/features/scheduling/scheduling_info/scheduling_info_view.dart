import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
      body: DefaultScrollView(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomRight,
              colors: [AppColors.blue, AppColors.baseBlue03],
            ),
          ),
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
                      Text(
                        l10n.schedulingInfoLabel,
                        style: AppFonts.golosTextSemiBold(14, AppColors.white),
                      ),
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
                  RoundedButton(
                    flatColor: AppColors.waterGrey,
                    onPressed: viewModel.didTapNext,
                    label: l10n.defaultContinueInputTitle,
                    flatTextColor: AppColors.baseBlue03,
                    textStyle:
                        AppFonts.golosTextSemiBold(18, AppColors.baseBlue03),
                    height: textScale > 1 ? textScale * 65 : null,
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
