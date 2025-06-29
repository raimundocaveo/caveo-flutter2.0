import 'package:flutter/material.dart';
import '../../tokens.dart';

class HorizontalStretchTransform extends GradientTransform {
  final double scaleX;

  const HorizontalStretchTransform(this.scaleX);

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final centerX = bounds.width / 2;
    final centerY = bounds.height;

    return Matrix4.identity()
      ..translate(centerX, centerY)
      ..scale(scaleX, 1.0)
      ..translate(-centerX, -centerY);
  }
}

class GradientBackground extends StatelessWidget {
  final Widget child;
  const GradientBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.darkBackground.s500,
        borderRadius: BorderRadius.circular(16),
        gradient: RadialGradient(
          center: Alignment.bottomCenter,
          radius: 1.0,
          colors: [
            Tokens.colors.digitalBlue.s500.withOpacity(0.15),
            const Color(0x00004A59),
          ],
          stops: const [0.1, 0.60],
          transform: const HorizontalStretchTransform(1.5),
        ),
      ),
      child: child,
    );
  }
}
