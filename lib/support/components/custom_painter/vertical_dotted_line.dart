import 'package:flutter/material.dart';

class VerticalDottedLine extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black26
      ..strokeWidth = 15;

    for (var i = 0.0; i < 40; i += 15) {
      canvas.drawCircle(Offset(0.0, i + 12), 3, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
