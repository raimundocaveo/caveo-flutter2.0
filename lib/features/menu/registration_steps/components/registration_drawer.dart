import 'package:flutter/material.dart';

import '../../../../support/components/shadow_separator.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/localize.dart';
import '../models/step_registration.dart';
import 'registration_status_circle.dart';

class RegistrationDrawer extends StatelessWidget {
  const RegistrationDrawer({
    super.key,
    required this.steps,
    required this.onTapStep,
  });

  final List<StepRegistration> steps;
  final Function(int index) onTapStep;

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: AppColors.blue01,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            UnconstrainedBox(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: IconButton.styleFrom(backgroundColor: AppColors.transparentWhite),
                icon: const Icon(Icons.close, color: AppColors.white),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.registrationStepsChoseAStepLabel,
              style: AppFonts.golosTextMedium(24, AppColors.white),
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
            const SizedBox(height: 16),
            Expanded(
              child: Stack(
                children: [
                  ListView.separated(
                    itemCount: steps.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (_, index) {
                      return Padding(
                        padding: EdgeInsets.only(
                          top: index == 0 ? 24 : 0,
                          bottom: index == (steps.length - 1) ? 16 : 0,
                        ),
                        child: RegistrationDrawerItem(
                          step: steps[index],
                          onTap: () {
                            onTapStep.call(index);
                            Navigator.of(context).pop();
                          },
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                  ),
                  const ShadowSeparator(color: AppColors.blue01),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegistrationDrawerItem extends StatelessWidget {
  const RegistrationDrawerItem({
    super.key,
    required this.step,
    this.onTap,
  });

  final StepRegistration step;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: const BorderRadius.all(Radius.circular(8)),
        border: Border(left: BorderSide(width: 4, color: step.registrationStatus.color)),
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(step.name, style: AppFonts.golosTextMedium(14, step.registrationStatus.color)),
                  const SizedBox(height: 8),
                  Text(step.title, style: AppFonts.golosTextMedium(14, AppColors.white)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            RegistrationStatusCircle(step: step),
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
