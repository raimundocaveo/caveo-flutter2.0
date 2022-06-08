import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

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
      this.shape, this.sizeButtonHeight})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final disabledColor = Color(0xFFE9EEF6);

    return Container(
      height: sizeButtonHeight ?? 48,
      child: Column(
        children: [
          Expanded(
              child: TextButton(

            style: TextButton.styleFrom(
              primary: Colors.black,
              textStyle: TextStyles.labelLightButton,
              shape: RoundedRectangleBorder(
                borderRadius: borderRadius ?? BorderRadius.circular(0.0),
              ),
              padding: const EdgeInsets.all(0.0),
            ),
            onPressed: disabled ? null : onPressed,
            child: Ink(
              decoration: BoxDecoration(
                color: disabled ? disabledColor : (flat ? flatColor : null),
                shape: BoxShape.rectangle,
                border: flat ? Border.all(width: 2.0, color: flatBorderColor ?? startColor) : null,
                borderRadius: borderRadius ?? BorderRadius.circular(0.0),
                gradient: (disabled || flat)
                    ? null
                    : LinearGradient(
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                        stops: [0.5, 1],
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
