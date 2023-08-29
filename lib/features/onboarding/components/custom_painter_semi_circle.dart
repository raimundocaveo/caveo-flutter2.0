import 'dart:math';

import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';

class CustomPainterSemiCircle extends CustomPainter {
  double _degreeToRadians(num degree) {
    return ((degree * pi) / 180);
  }

  @override
  void paint(Canvas canvas, Size size) {
    const screenOverflow = 50.0;
    const topPosition = 4.0;
    const leftPosition = -screenOverflow;
    final rightPosition = size.width + screenOverflow;
    final bottomPosition = size.width + screenOverflow;

    final rect = Rect.fromLTRB(
      leftPosition,
      topPosition,
      rightPosition,
      bottomPosition,
    );

    final paint = Paint();
    const useCenter = true;
    final startAngle = _degreeToRadians(0);
    final sweepAngle = _degreeToRadians(360);
    paint.style = PaintingStyle.fill;
    paint.color = AppColors.white01;
    canvas.drawArc(rect, startAngle, sweepAngle, useCenter, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
