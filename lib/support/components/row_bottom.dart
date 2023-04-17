import 'package:flutter/material.dart';

import '../extensions/widget_extension.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class ResumeReportItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isLoading;
  final Color? color;

  const ResumeReportItem({
    super.key,
    this.color,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: ApplicationTypography.poppinsSemiBold(12, color ?? ApplicationColors.grey),
            ).placeholder(isLoading: isLoading),
            isLoading ? const SizedBox(height: 8) : const SizedBox.shrink(),
            FittedBox(
              child: Text(
                subtitle,
                style: ApplicationTypography.poppinsRegular(16, color ?? ApplicationColors.darkGrey),
              ).placeholder(isLoading: isLoading),
            ),
          ],
        ),
      ),
    );
  }
}
