import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/localize.dart';
import '../models/step_registration.dart';
import 'widgets/registration_status_chip.dart';
import 'widgets/registration_step_item.dart';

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
