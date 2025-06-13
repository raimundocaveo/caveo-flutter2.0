import 'package:flutter/material.dart';

import '../../tokens.dart';

enum AlertType {
  success,
  warning,
  error,
}

class Alert extends StatelessWidget {
  final AlertType type;
  final Widget body;
  final bool isDarkMode;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final Color? backgroundColor;

  const Alert({
    super.key,
    required this.type,
    required this.body,
    this.isDarkMode = false,
    this.onTap,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final gradientColors = _getGradientColors(type);
    final borderRadius = BorderRadius.circular(Tokens.borderRadius.r12);
    final backgroundColorMode = isDarkMode
        ? Tokens.colors.brand.s800
        : Tokens.colors.lightBackground.s500;

    return ClipRRect(
      borderRadius: borderRadius,
      child: Stack(
        children: [
          Material(
            color: Colors.transparent,
            child: Ink(
              decoration: BoxDecoration(
                color: backgroundColor ?? backgroundColorMode,
                borderRadius: borderRadius,
              ),
              child: InkWell(
                borderRadius: borderRadius,
                onTap: onTap,
                child: Padding(
                  padding: padding ?? EdgeInsets.all(Tokens.spacing.s16),
                  child: body,
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Color> _getGradientColors(AlertType type) {
    switch (type) {
      case AlertType.success:
        return [
          Tokens.colors.brandGreen.s500,
          Tokens.colors.digitalBlue.s500,
        ];
      case AlertType.warning:
        return [
          Tokens.colors.warning.s500,
          Tokens.colors.warning.s500,
        ];
      case AlertType.error:
        return [
          Tokens.colors.error.s500,
          Tokens.colors.error.s500,
        ];
    }
  }
}
