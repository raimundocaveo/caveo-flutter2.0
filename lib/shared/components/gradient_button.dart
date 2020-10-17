import 'package:flutter/material.dart';

class GradientButton extends StatelessWidget {
  final Widget child;
  final Color startColor;
  final Color endColor;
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
                shape: BoxShape.rectangle,
                borderRadius: borderRadius ?? BorderRadius.circular(0.0),
                gradient: LinearGradient(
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
