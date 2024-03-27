import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../models/step_registration.dart';

class RegistrationStepButton extends StatelessWidget {
  const RegistrationStepButton({
    super.key,
    required this.step,
    this.didTap,
  });

  final StepRegistration step;
  final VoidCallback? didTap;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 1,
      child: OutlinedButton(
        onPressed: didTap,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
          side: BorderSide(
            width: 2,
            color: switch (step.registrationStatus) {
              RegistrationStatusEnum.progress => AppColors.white,
              _ => AppColors.transparent,
            },
          ),
          backgroundColor: switch (step.registrationStatus) {
            RegistrationStatusEnum.complete => AppColors.white15,
            RegistrationStatusEnum.incomplete => AppColors.white15,
            _ => AppColors.transparent,
          },
          foregroundColor: AppColors.transparent,
        ),
        child: step.registrationStatus != RegistrationStatusEnum.complete
            ? Text(
                step.registrationEnum.index.toString(),
                textAlign: TextAlign.center,
                style: AppFonts.golosTextMedium(
                  16,
                  step.registrationStatus == RegistrationStatusEnum.progress ? AppColors.white : AppColors.blue01,
                ),
              )
            : const Icon(Icons.check, color: AppColors.white),
      ),
    );
  }
}
