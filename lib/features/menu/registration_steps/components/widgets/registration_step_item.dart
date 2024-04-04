import 'package:flutter/material.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../models/registration_status_enum.dart';
import 'registration_status_circle.dart';

class RegistrationStepItem extends StatelessWidget {
  const RegistrationStepItem({
    super.key,
    required this.name,
    required this.title,
    required this.status,
    this.onTap,
  });

  final String name;
  final String title;
  final RegistrationStatusEnum status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        border: status.border,
        color: status.backgroundColor,
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppFonts.golosTextMedium(14, status.foregroundColor)),
                  const SizedBox(height: 8),
                  Text(title, style: AppFonts.golosTextMedium(14, AppColors.white)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            RegistrationStatusCircle(status: status),
          ],
        ),
      ),
    );
  }
}
