import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/localize.dart';
import '../models/registration_status_enum.dart';
import '../models/step_registration.dart';
import 'widgets/registration_status_circle.dart';

class RegistrationStepsSummary extends StatelessWidget {
  const RegistrationStepsSummary({
    super.key,
    required this.steps,
    required this.title,
    this.onTap,
  });

  final List<StepRegistration> steps;
  final String title;
  final Function(int stepIndex)? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: AppFonts.golosTextMedium(20, AppColors.white),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.registrationStepsCompletesLabel(steps.countCompleteRegistrations, steps.length),
          style: AppFonts.golosTextRegular(16, AppColors.white07),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            RegistrationStatusChip(title: l10n.registrationStepsCompleteLabel, color: AppColors.green),
            RegistrationStatusChip(title: l10n.registrationStepsCurrentLabel, color: AppColors.white07),
            RegistrationStatusChip(title: l10n.registrationStepsRemainingLabel, color: AppColors.yellow),
          ],
        ),
        const SizedBox(height: 24),
        ListView.separated(
          shrinkWrap: true,
          itemCount: steps.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, index) {
            return RegistrationStepItem(
              name: steps[index].name,
              title: steps[index].title,
              status: steps[index].status,
              onTap: () => onTap?.call(index),
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 16),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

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
