import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../styles/app_colors.dart';

class SvgViewer extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final Color? color;

  const SvgViewer({
    super.key,
    this.width,
    this.height,
    this.color,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      colorFilter: _colorFilter(),
      height: height,
      width: width,
    );
  }

  ColorFilter? _colorFilter() {
    if (color != null) return ColorFilter.mode(color ?? AppColors.transparent, BlendMode.srcIn);
  }
}
