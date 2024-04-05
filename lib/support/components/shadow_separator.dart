import 'package:flutter/material.dart';

import '../styles/app_colors.dart';

class ShadowSeparator extends StatelessWidget {
  final double? width;
  final double height;
  final Color color;
  final bool vertical;

  const ShadowSeparator({
    super.key,
    this.width,
    this.height = 24,
    this.color = AppColors.white,
    this.vertical = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      foregroundDecoration: BoxDecoration(
        gradient: LinearGradient(
          begin: vertical ? Alignment.centerLeft : Alignment.topCenter,
          end: vertical ? Alignment.centerRight : Alignment.bottomCenter,
          colors: [
            color,
            color.withOpacity(0.8),
            color.withOpacity(0.5),
            color.withOpacity(0),
          ],
        ),
      ),
    );
  }
}
