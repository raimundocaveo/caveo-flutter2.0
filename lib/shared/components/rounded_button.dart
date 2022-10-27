import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../support/styles/application_colors.dart';
import '../../support/styles/application_typography.dart';
import 'gradient_button.dart';

class RoundedButton extends StatelessWidget {
  final bool loading;
  final bool disabled;
  final bool flat;
  final String label;
  final Function()? onPressed;
  final Color flatColor;
  final Color? flatTextColor;
  final Color? flatBorderColor;
  final Icon? leftIcon;

  const RoundedButton({
    super.key,
    required this.label,
    this.onPressed,
    this.leftIcon,
    this.loading = false,
    this.flat = false,
    this.disabled = false,
    this.flatBorderColor,
    this.flatTextColor,
    this.flatColor = const Color(0xFFE9EEF6),
  });

  Widget buildLoading() {
    final color = flat ? flatColor : Colors.white;
    return FittedBox(
      child: SpinKitThreeBounce(size: 30, color: color.withAlpha(100)),
    );
  }

  Widget buildContent(BuildContext context) {
    final textColor = flat ? (flatTextColor ?? Theme.of(context).primaryColor) : Colors.white;
    final textWidget = Text(label, style: ApplicationTypography.labelButtonText.copyWith(color: textColor));

    final children = <Widget>[];

    if (leftIcon != null) {
      children.add(Icon(
        leftIcon!.icon,
        color: textColor,
        size: leftIcon!.size,
      ));
      children.add(
        const SizedBox(
          width: 16,
        ),
      );
    }

    children.add(textWidget);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: GradientButton(
        disabled: disabled,
        flat: flat,
        flatColor: flatColor,
        flatBorderColor: flatBorderColor ?? ApplicationColors.baseBlue01,
        borderRadius: BorderRadius.circular(32.0),
        startColor: Theme.of(context).primaryColor,
        endColor: Theme.of(context).colorScheme.secondary,
        onPressed: onPressed!,
        child: loading ? buildLoading() : buildContent(context),
      ),
    );
  }
}
