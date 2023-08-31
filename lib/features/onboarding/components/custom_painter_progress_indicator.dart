import 'dart:math';

import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';

class CustomPainterProgressIndicator extends CustomPainter {
  final double progressPercentage;
  final Color backgroundColor;

  CustomPainterProgressIndicator({
    required this.progressPercentage,
    this.backgroundColor = AppColors.blue01,
  });

  double _degreeToRadians(double degree) {
    return ((degree * pi) / 180);
  }

  @override
  void paint(Canvas canvas, Size size) {
    const screenOverflow = 50.0;
    const topPosition = 0.0;
    const leftPosition = -screenOverflow;
    final rightPosition = size.width + screenOverflow;
    final bottomPosition = size.width + screenOverflow;

    final rect = Rect.fromLTRB(
      leftPosition,
      topPosition,
      rightPosition,
      bottomPosition,
    );

    var finishAngle = 0.0;
    const totalAngle = 180;
    const progressArcOverflow = 25;
    const percentageBreakpoint = 0.5;

    if (progressPercentage < percentageBreakpoint) {
      finishAngle = (totalAngle * progressPercentage) + progressArcOverflow;
    } else {
      finishAngle = (totalAngle * progressPercentage) - progressArcOverflow;
    }

    final paint = Paint();
    const useCenter = false;
    final startAngle = _degreeToRadians(180);
    final sweepAngle = _degreeToRadians(finishAngle);
    paint.color = backgroundColor;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 10;
    canvas.drawArc(rect, startAngle, sweepAngle, useCenter, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
