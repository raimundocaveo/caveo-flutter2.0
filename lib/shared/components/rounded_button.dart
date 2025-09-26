import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../design-system/tokens.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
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
  final double? height;
  final TextStyle? textStyle;

  RoundedButton({
    super.key,
    required this.label,
    this.onPressed,
    this.leftIcon,
    this.loading = false,
    this.flat = true,
    this.disabled = false,
    this.flatBorderColor,
    this.flatTextColor,
    this.height,
    this.textStyle,
    Color? flatColor,
  }) : flatColor = flatColor ?? Tokens.colors.brand.s600;

  Widget buildLoading() {
    return FittedBox(
      child: SpinKitThreeBounce(
        size: 30,
        color: AppColors.white.withAlpha(100),
      ),
    );
  }

  Widget buildContent(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1.0);

    final textWidget = Text(
      label,
      overflow: textScale > 1 ? null : TextOverflow.ellipsis,
      style: textStyle ??
          AppFonts.golosTextRegular(17, flatTextColor ?? AppColors.white),
      softWrap: textScale > 1,
    );

    final children = <Widget>[];

    if (leftIcon != null) {
      children.add(Icon(
        leftIcon!.icon,
        color: flatTextColor,
        size: leftIcon!.size,
      ));
      children.add(const SizedBox(width: 16));
    }

    children.add(
      Flexible(child: textWidget),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.of(context).textScaler.scale(1.0);

    return GradientButton(
      height: textScale > 1 ? (height ?? 50) * textScale : (height ?? 50),
      disabled: disabled,
      flat: flat,
      flatColor: flatColor,
      flatBorderColor: flatBorderColor ?? ApplicationColors.transparent,
      borderRadius: BorderRadius.circular(32.0),
      startColor: Theme.of(context).primaryColor,
      endColor: Theme.of(context).colorScheme.secondary,
      onPressed: onPressed,
      child: loading ? buildLoading() : buildContent(context),
    );
  }
}
