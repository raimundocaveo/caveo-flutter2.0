import 'package:flutter/material.dart';

import '../../support/styles/application_colors.dart';
import '../../support/styles/application_typography.dart';

class GradientButton extends StatelessWidget {
  final bool flat;
  final bool disabled;
  final Widget child;
  final Color startColor;
  final Color endColor;
  final double sizeButtonHeight;
  final Color flatColor;
  final Color flatBorderColor;
  final Function onPressed;
  final ShapeBorder shape;
  final BorderRadiusGeometry borderRadius;

  const GradientButton(
      {Key key,
      @required this.startColor,
      @required this.endColor,
      @required this.child,
      this.borderRadius,
      this.onPressed,
      this.flatColor,
      this.flatBorderColor,
      this.flat = false,
      this.disabled = false,
      this.shape,
      this.sizeButtonHeight})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    const disabledColor = ApplicationColors.lightGray02;

    return SizedBox(
      height: sizeButtonHeight ?? 48,
      child: Column(
        children: [
          Expanded(
              child: TextButton(
            style: TextButton.styleFrom(
              primary: Colors.black,
              textStyle: ApplicationTypography.labelLightButton,
              shape: RoundedRectangleBorder(
                borderRadius: borderRadius ?? BorderRadius.circular(0.0),
              ),
              padding: const EdgeInsets.all(0.0),
            ),
            onPressed: disabled ? null : onPressed,
            child: Ink(
              decoration: BoxDecoration(
                color: disabled ? disabledColor : (flat ? flatColor : null),
                border: flat ? Border.all(width: 2.0, color: flatBorderColor ?? startColor) : null,
                borderRadius: borderRadius ?? BorderRadius.circular(0.0),
                gradient: (disabled || flat)
                    ? null
                    : LinearGradient(
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                        stops: const [0.5, 1],
                        colors: [
                          startColor,
                          endColor,
                        ],
                      ),
              ),
              child: Container(
                alignment: Alignment.center,
                child: child,
              ),
            ),
          )),
        ],
      ),
    );
  }
}
