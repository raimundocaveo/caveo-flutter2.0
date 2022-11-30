import 'package:flutter/material.dart';

import '../extensions/widget_extension.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class ResumeReportItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isLoading;

  const ResumeReportItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ApplicationTypography.segoeBold(14, ApplicationColors.white),
        ).placeholder(isLoading: isLoading),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: ApplicationTypography.segoeBold(20, ApplicationColors.green),
        ).placeholder(isLoading: isLoading),
      ],
    );
  }
}
