import 'package:flutter/material.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/components/image_viewer.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import '../models/step_registration.dart';
import 'registration_steps_summary.dart';

class RegistrationPageView extends StatefulWidget {
  const RegistrationPageView({
    super.key,
    required this.step,
    required this.onTapEmitCertificate,
    required this.onTapMyWallet,
    required this.stepFourCustomButtonLabel,
    required this.onTapStepFourCustomButton,
  });

  final StepRegistration step;
  final VoidCallback onTapEmitCertificate;
  final VoidCallback onTapMyWallet;
  final String stepFourCustomButtonLabel;
  final VoidCallback onTapStepFourCustomButton;

  @override
  State<RegistrationPageView> createState() => _RegistrationPageViewState();
}

class _RegistrationPageViewState extends State<RegistrationPageView> {
  static const stepOne = '1';
  static const stepTwo = '2';
  static const stepFour = '4';

  var scale = 0.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(Durations.short4, () {
      setState(() {
        scale = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          AnimatedScale(
            scale: scale,
            duration: Durations.long4,
            curve: Curves.easeOutBack,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 56),
              child: AspectRatio(
                aspectRatio: 1.0,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.blueLightGrey,
                  ),
                  child: ImageViewer(
                    assetPath: widget.step.icon,
                    assetErrorPath: Constants.imgCompanyRegularization,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.step.name,
                style: AppFonts.golosTextMedium(16, widget.step.status.color),
              ),
              const SizedBox(height: 12),
              Text(
                widget.step.title,
                style: AppFonts.golosTextBold(20, AppColors.white),
              ),
              const SizedBox(height: 12),
              Visibility(
                visible: widget.step.description?.isNotEmpty ?? false,
                child: Text(
                  widget.step.description ?? '',
                  style: AppFonts.golosTextRegular(16, AppColors.white07),
                ),
              ),
              switch (widget.step.stepIndex) {
                stepOne || stepTwo => Padding(
                    padding: const EdgeInsets.only(top: 32),
                    child: RoundedButton(
                      label: l10n.registrationStepsEmitCertificateInputTitle,
                      onPressed: widget.onTapEmitCertificate,
                    ),
                  ),
                stepFour => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 32),
                        child: RoundedButton(
                          label: l10n
                              .registrationStepsSeeDocumentsWalletInputTitle,
                          flatColor: AppColors.white15,
                          flatTextColor: AppColors.white,
                          onPressed: widget.onTapMyWallet,
                          leftIcon: const Icon(Icons.article_outlined),
                          height: textScale > 1 ? textScale * 32 : 60,
                        ),
                      ),
                      Visibility(
                        visible: widget.stepFourCustomButtonLabel.isNotEmpty,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: RoundedButton(
                              label: widget.stepFourCustomButtonLabel,
                              onPressed: widget.onTapStepFourCustomButton,
                              height: textScale > 1 ? textScale * 32 : 60),
                        ),
                      ),
                    ],
                  ),
                _ => const SizedBox.shrink(),
              },
            ],
          ),
          const SizedBox(height: 32),
          if (widget.step.subSteps
              case final List<StepRegistration> substeps) ...[
            RegistrationStepsSummary(
              steps: substeps,
              title: l10n.registrationStepsToFinishLabel,
            )
          ],
        ],
      ),
    );
  }
}
