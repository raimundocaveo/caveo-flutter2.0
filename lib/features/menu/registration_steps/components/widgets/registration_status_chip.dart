import 'package:flutter/material.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';

class RegistrationStatusChip extends StatelessWidget {
  const RegistrationStatusChip({
    super.key,
    required this.color,
    required this.title,
  });

  final Color color;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: 12, color: color),
        const SizedBox(width: 8),
        Text(title, style: AppFonts.golosTextMedium(12, AppColors.white)),
      ],
    );
  }
}
