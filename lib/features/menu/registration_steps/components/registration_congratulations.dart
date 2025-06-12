import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../shared/components/rounded_button.dart';
import '../../../../support/components/image_viewer.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import '../models/step_registration.dart';

class RegistrationCongratulations extends StatefulWidget {
  const RegistrationCongratulations({
    super.key,
    required this.step,
    required this.isConcludeButtonVisible,
    this.showAnimation,
    this.didTapConclude,
  });

  final StepRegistration step;
  final VoidCallback? showAnimation;
  final VoidCallback? didTapConclude;
  final bool isConcludeButtonVisible;

  @override
  State<RegistrationCongratulations> createState() =>
      _RegistrationPageViewState();
}

class _RegistrationPageViewState extends State<RegistrationCongratulations>
    with SingleTickerProviderStateMixin {
  var _imageScale = 0.0;
  var _circleScale = 0.0;
  var _confettiOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  Future<void> _setupAnimations() async {
    await Future.delayed(Durations.short1);

    setState(() {
      _imageScale = 1.0;
      _circleScale = 0.6;
    });

    await Future.delayed(Durations.extralong2);

    setState(() {
      _imageScale = 0.9;
      _circleScale = 1.0;
      _confettiOpacity = 1.0;
    });

    widget.showAnimation?.call();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GradientBackground(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                AnimatedScale(
                  scale: _circleScale,
                  duration: Durations.long4,
                  curve: Curves.easeOutBack,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Tokens.colors.brand.s700,
                        ),
                      ),
                    ),
                  ),
                ),
                AnimatedScale(
                  scale: _circleScale,
                  duration: Durations.long4,
                  curve: Curves.easeOutBack,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: AnimatedOpacity(
                        opacity: _confettiOpacity,
                        duration: Durations.short4,
                        child: SvgPicture.asset(Constants.imgConfetti),
                      ),
                    ),
                  ),
                ),
                AnimatedScale(
                  scale: _imageScale,
                  duration: Durations.long4,
                  curve: Curves.easeOutBack,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: ImageViewer(
                        assetPath: widget.step.icon,
                        assetErrorPath: Constants.imgStepsFinished,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.step.name,
                      style: Tokens.typography.paragraph01Medium
                          .copyWith(color: widget.step.status.color)),
                  const SizedBox(height: 8),
                  Text(widget.step.title,
                      style: Tokens.typography.display01Bold
                          .copyWith(color: Tokens.colors.brandWhite.s50)),
                  const SizedBox(height: 12),
                  Visibility(
                    visible: widget.step.description?.isNotEmpty ?? false,
                    child: Text(widget.step.description ?? '',
                        style: Tokens.typography.paragraph01Regular
                            .copyWith(color: AppColors.white07)),
                  ),
                ]),
            Visibility(
              visible: widget.isConcludeButtonVisible,
              child: Padding(
                padding: const EdgeInsets.only(top: 32),
                child: ButtonWidget(
                  text: l10n.registrationStepsConcludeInputTitle,
                  onPressed: widget.didTapConclude,
                  variant: ButtonVariant.secondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
