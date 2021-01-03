import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  final bool flat;
  final Widget child;
  final Color startColor;
  final Color endColor;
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
      this.shape})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      child: Column(
        children: [
          Expanded(
              child: RaisedButton(
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(0.0),
            ),
            onPressed: onPressed,
            padding: const EdgeInsets.all(0.0),
            child: Ink(
              decoration: BoxDecoration(
                color: flat ? flatColor : null,
                shape: BoxShape.rectangle,
                border: flat ? Border.all(width: 2.0, color: flatBorderColor ?? startColor) : null,
                borderRadius: borderRadius ?? BorderRadius.circular(0.0),
                gradient: flat ? null : LinearGradient(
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
