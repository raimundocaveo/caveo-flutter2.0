import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../support/components/image_viewer.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../models/step_registration.dart';

class RegistrationCongratulations extends StatefulWidget {
  const RegistrationCongratulations({
    super.key,
    required this.step,
    this.showAnimation,
  });

  final StepRegistration step;
  final VoidCallback? showAnimation;

  @override
  State<RegistrationCongratulations> createState() => _RegistrationPageViewState();
}

class _RegistrationPageViewState extends State<RegistrationCongratulations> with SingleTickerProviderStateMixin {
  var _imgScale = 0.0;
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
      _imgScale = 1.0;
      _circleScale = 0.6;
    });

    await Future.delayed(Durations.extralong2);

    setState(() {
      _imgScale = 0.9;
      _circleScale = 1.0;
      _confettiOpacity = 1.0;
    });

    widget.showAnimation?.call();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        color: AppColors.blue01,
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
                      aspectRatio: 1 / 1,
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.blueLightGrey,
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
                      aspectRatio: 1 / 1,
                      child: AnimatedOpacity(
                        opacity: _confettiOpacity,
                        duration: Durations.short4,
                        child: SvgPicture.asset(Constants.imgConfetti),
                      ),
                    ),
                  ),
                ),
                AnimatedScale(
                  scale: _imgScale,
                  duration: Durations.long4,
                  curve: Curves.easeOutBack,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: AspectRatio(
                      aspectRatio: 1 / 1,
                      child: ImageViewer(
                        // assetPath: widget.step.icon,
                        assetPath: Constants.imgStepsFinished,
                        assetErrorPath: Constants.imgStepsFinished,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              widget.step.name,
              style: AppFonts.golosTextMedium(16, widget.step.status.foregroundColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              widget.step.title,
              style: AppFonts.golosTextBold(40, AppColors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Visibility(
              visible: widget.step.description?.isNotEmpty ?? false,
              child: Text(
                widget.step.description ?? '',
                style: AppFonts.golosTextRegular(16, AppColors.white07),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
