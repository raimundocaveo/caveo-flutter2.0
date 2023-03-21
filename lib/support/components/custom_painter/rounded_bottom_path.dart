import 'package:flutter/material.dart';

class RoundedBottomPath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final width = size.width;
    final height = size.height;

    final path = Path();

    path.lineTo(0, height - 50);
    path.quadraticBezierTo(width * 0.5, height + 50, width, height - 50);
    path.lineTo(width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
