import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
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
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Tokens.colors.brand.s700,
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
                style: Tokens.typography.paragraph01Regular
                    .copyWith(color: widget.step.status.color),
              ),
              const SizedBox(height: 12),
              Text(
                widget.step.title,
                style: Tokens.typography.display01Bold
                    .copyWith(color: Tokens.colors.brandWhite.s50),
              ),
              const SizedBox(height: 12),
              Visibility(
                visible: widget.step.description?.isNotEmpty ?? false,
                child: Text(
                  widget.step.description ?? '',
                  style: Tokens.typography.paragraph01Regular
                      .copyWith(color: AppColors.white07),
                ),
              ),
              switch (widget.step.stepIndex) {
                stepOne || stepTwo => Padding(
                    padding: const EdgeInsets.only(top: 32),
                    child: ButtonWidget(
                      text: l10n.registrationStepsEmitCertificateInputTitle,
                      onPressed: widget.onTapEmitCertificate,
                      variant: ButtonVariant.secondary,
                    ),
                  ),
                stepFour => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 32),
                        child: ButtonWidget(
                          text: l10n
                              .registrationStepsSeeDocumentsWalletInputTitle,
                          onPressed: widget.onTapMyWallet,
                          icon: const Icon(Icons.article_outlined),
                          variant: ButtonVariant.secondary,
                        ),
                      ),
                      Visibility(
                        visible: widget.stepFourCustomButtonLabel.isNotEmpty,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: ButtonWidget(
                            text: widget.stepFourCustomButtonLabel,
                            onPressed: widget.onTapStepFourCustomButton,
                            variant: ButtonVariant.secondary,
                          ),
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
