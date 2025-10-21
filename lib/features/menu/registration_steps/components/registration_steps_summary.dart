import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/utils/localize.dart';
import '../models/registration_status_enum.dart';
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
          style: Tokens.typography.display01Medium.copyWith(
            color: Tokens.colors.brandWhite.s50,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.registrationStepsCompletesLabel(
            steps.countCompleteRegistrations,
            steps.length,
          ),
          style: Tokens.typography.heading02Regular.copyWith(
            color: AppColors.white07,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: RegistrationStatusEnum.values.reversed.map((status) {
            return RegistrationStatusChip(
              title: status.title,
              color: status.color,
            );
          }).toList(),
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
          separatorBuilder: (_, _) => const SizedBox(height: 16),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
