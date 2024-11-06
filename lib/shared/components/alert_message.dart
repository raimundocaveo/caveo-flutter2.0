import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';

class AlertMessage extends StatelessWidget {
  // Title properties
  final String title;
  final double titleSize;
  final Color titleColor;

  // Message properties
  final String message;
  final double messageSize;
  final Color messageColor;

  // Icon properties
  final IconData icon;
  final Color iconColor;
  final double iconSize;
  final EdgeInsets iconPadding;

  // Callback function for tap action
  final VoidCallback onTap;

  // Container properties
  final Color containerOutlineColor;
  final Color containerBackground;

  const AlertMessage({
    super.key,
    required this.title,
    required this.message,
    required this.onTap,
    this.titleSize = 14,
    this.titleColor = AppColors.secondaryError,
    this.messageSize = 12,
    this.messageColor = AppColors.grey,
    this.icon = Icons.chevron_right,
    this.iconColor = AppColors.secondaryError,
    this.iconSize = 16,
    this.iconPadding = const EdgeInsets.all(16),
    this.containerOutlineColor = AppColors.secondaryError,
    this.containerBackground = AppColors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: containerBackground,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        splashColor: containerBackground.withOpacity(0.2),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: containerOutlineColor, width: 0.3),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppFonts.golosTextSemiBold(titleSize, titleColor),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      message,
                      style: AppFonts.golosTextRegular(messageSize, messageColor),
                    ),
                  ],
                ),
              ),
              // 24px gap between text and button
              const SizedBox(width: 24),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(30),
                  splashColor: iconColor.withOpacity(0.2),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: iconColor.withOpacity(0.2),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Icon(
                      icon,
                      color: iconColor,
                      size: iconSize,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
