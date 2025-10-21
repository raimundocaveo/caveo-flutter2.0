import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart';
import '../../tokens.dart';

class HorizontalStretchTransform extends GradientTransform {
  final double scaleX;

  const HorizontalStretchTransform(this.scaleX);

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final centerX = bounds.width / 2;
    final centerY = bounds.height;

    return Matrix4.identity()
      ..translateByVector3(Vector3(centerX, centerY, 0.0))
      ..scaleByVector3(Vector3(scaleX, 1.0, 1.0))
      ..translateByVector3(Vector3(-centerX, -centerY, 0.0));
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
            Tokens.colors.digitalBlue.s500.withValues(alpha: 0.15),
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
