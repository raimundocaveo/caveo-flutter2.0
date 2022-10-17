import 'package:flutter/material.dart';

import '../../shared/components/gradient_button.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class ContinueButton extends StatelessWidget {
  final bool submitProgress;
  final String? label;
  final Function() onPressed;

  const ContinueButton({super.key, this.submitProgress = false, required this.onPressed, this.label});

  Widget get _labelButtonHelper {
    if (submitProgress) {
      return Text(label ?? 'Registrar', style: ApplicationTypography.labelButtonText);
    }
    return const Text('Continuar', style: ApplicationTypography.labelButtonText);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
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
