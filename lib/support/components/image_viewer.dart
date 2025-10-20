import 'package:flutter/material.dart';

import '../styles/app_colors.dart';

class ImageViewer extends StatelessWidget {
  final BoxFit fit;
  final double? width;
  final double? height;
  final String assetPath;
  final String assetErrorPath;
  final Color errorIconColor;
  final AlignmentGeometry alignment;

  const ImageViewer({
    required this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.assetErrorPath = '',
    this.errorIconColor = AppColors.lightGrey01,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: fit,
      width: width,
      height: height,
      alignment: alignment,
      errorBuilder: _errorBuilder,
    );
  }

  Widget _errorBuilder(BuildContext context, Object error, StackTrace? stackTrace) {
    if (assetErrorPath.isEmpty) {
      return Icon(
        Icons.image_not_supported_rounded,
        color: errorIconColor,
      );
    }

    return Image.asset(
      assetErrorPath,
      fit: fit,
      width: width,
      height: height,
      alignment: alignment,
    );
  }
}
