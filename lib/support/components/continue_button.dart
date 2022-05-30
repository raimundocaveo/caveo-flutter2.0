import 'package:flutter/material.dart';

import '../../shared/components/gradient_button.dart';
import '../../shared/utils/app_text_styles.dart';
import '../styles/colors/application_colors.dart';

class ContinueButton extends StatelessWidget {
  final bool submitProgress;
  final String label;
  final Function() onPressed;

  const ContinueButton({Key key, this.submitProgress = false, @required this.onPressed, this.label}) : super(key: key);

  Widget get _labelButtonHelper {
    if (submitProgress) {
      return Text(label ?? 'Registrar', style: TextStyles.labelButtonText);
    }
    return const Text('Continuar', style: TextStyles.labelButtonText);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      child: GradientButton(
        onPressed: onPressed,
        child: _labelButtonHelper,
        endColor: ApplicationColors.baseBlue02,
        borderRadius: BorderRadius.circular(32.0),
        startColor: ApplicationColors.baseBlue01,
      ),
    );
  }
}
