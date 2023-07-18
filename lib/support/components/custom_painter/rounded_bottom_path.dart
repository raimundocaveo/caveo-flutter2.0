import 'package:flutter/material.dart';

class RoundedBottomPath extends CustomClipper<Path> {
  final double? curve;

  RoundedBottomPath({this.curve});
  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;

    final path = Path();
    final adjust = curve ?? 50.0;

    path.lineTo(0, height - adjust);
    path.quadraticBezierTo(width * 0.5, height + adjust, width, height - adjust);
    path.lineTo(width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
