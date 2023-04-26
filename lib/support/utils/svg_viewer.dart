import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgViewer extends StatelessWidget {
  final double? width;
  final double? height;
  final String assetPath;
  final ColorFilter? colorFilter;

  const SvgViewer({
    super.key,
    this.width,
    this.height,
    this.colorFilter,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      colorFilter: colorFilter,
      height: height,
      width: width,
    );
  }
}
