import 'package:flutter/material.dart';

import '../../shared/components/gradient_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/localize.dart';

class ContinueButton extends StatelessWidget {
  final bool submitProgress;
  final String? label;
  final Function() onPressed;

  const ContinueButton({super.key, this.submitProgress = false, required this.onPressed, this.label});

  Widget get _labelButtonHelper {
    final l10n = Localize.instance.l10n;
    if (submitProgress) {
      return Text(
        label ?? l10n.continueButtonRegisterInputTitle,
        style: AppFonts.golosTextSemiBold(16, AppColors.white),
      );
    }
    return Text(
      l10n.continueButtonContinueInputTitle,
      style: AppFonts.golosTextSemiBold(16, AppColors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GradientButton(
        onPressed: onPressed,
        endColor: ApplicationColors.baseBlue02,
        borderRadius: BorderRadius.circular(32.0),
        startColor: ApplicationColors.baseBlue01,
        child: _labelButtonHelper,
      ),
    );
  }
}
