import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';

class GradientButton extends StatelessWidget {
  final bool flat;
  final bool disabled;
  final Widget child;
  final Color startColor;
  final Color endColor;
  final double? sizeButtonHeight;
  final Color? flatColor;
  final Color? flatBorderColor;
  final Function()? onPressed;
  final ShapeBorder? shape;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry? innerPadding;

  const GradientButton({
    super.key,
    required this.startColor,
    required this.endColor,
    required this.child,
    this.borderRadius,
    this.onPressed,
    this.flatColor,
    this.flatBorderColor,
    this.flat = false,
    this.disabled = false,
    this.shape,
    this.sizeButtonHeight,
    this.innerPadding,
  });

  @override
  Widget build(BuildContext context) {
    const disabledColor = ApplicationColors.lightGrey;

    return SizedBox(
      height: sizeButtonHeight ?? 48,
      child: Column(
        children: [
          Expanded(
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black,
                textStyle: AppFonts.golosTextSemiBold(14, AppColors.white),
                shape: RoundedRectangleBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(0.0),
                ),
                padding: const EdgeInsets.all(0.0),
              ),
              onPressed: disabled ? null : onPressed,
              child: Ink(
                decoration: BoxDecoration(
                  color: disabled ? disabledColor : (flat ? flatColor : null),
                  border: flat
                      ? Border.all(color: flatBorderColor ?? startColor)
                      : null,
                  borderRadius: borderRadius ?? BorderRadius.circular(0.0),
                  gradient: (disabled || flat)
                      ? null
                      : LinearGradient(
                          begin: Alignment.bottomLeft,
                          end: Alignment.topRight,
                          stops: const [0.5, 1],
                          colors: [startColor, endColor],
                        ),
                ),
                child: Container(
                  padding: innerPadding ??
                      const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 24,
                      ),
                  alignment: Alignment.center,
                  child: child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
