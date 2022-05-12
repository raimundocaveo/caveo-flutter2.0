import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../shared/components/gradient_button.dart';
import '../../shared/utils/app_text_styles.dart';
import '../styles/colors/application_colors.dart';

class ContinueButton extends StatelessWidget {
  final bool submitProgress;
  final Function() onPressed;

  const ContinueButton({Key key, this.submitProgress, @required this.onPressed}) : super(key: key);

  Widget get _labelButtonHelper {
    if (submitProgress) {
      return FittedBox(child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)));
    }
    return Text('Registrar', style: TextStyles.labelButtonText);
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
