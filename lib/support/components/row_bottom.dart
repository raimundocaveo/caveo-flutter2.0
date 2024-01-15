import 'package:flutter/material.dart';

import '../extensions/widget_extension.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import 'default_tooltip.dart';

class ResumeReportItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isLoading;
  final Color? color;
  final String tooltipMessage;

  const ResumeReportItem({
    super.key,
    this.color,
    this.tooltipMessage = '',
    required this.title,
    required this.subtitle,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: color ?? ApplicationColors.lightGrey80),
        borderRadius: const BorderRadius.all(
          Radius.circular(8),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            DefaultTooltip(
              isVisible: tooltipMessage.isNotEmpty,
              message: tooltipMessage,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppFonts.golosTextSemiBold(12, color ?? AppColors.grey),
                ).placeholder(isLoading: isLoading),
                const SizedBox(height: 8),
                FittedBox(
                  child: Text(
                    subtitle,
                    style: AppFonts.golosTextRegular(16, color ?? AppColors.darkGrey),
                  ).placeholder(isLoading: isLoading),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
