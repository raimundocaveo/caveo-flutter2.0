import 'package:flutter/material.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../models/registration_status_enum.dart';
import '../../models/step_registration.dart';

class RegistrationStepCircleButton extends StatelessWidget {
  const RegistrationStepCircleButton({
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
            color: switch (step.status) {
              RegistrationStatusEnum.progress => AppColors.white,
              _ => AppColors.transparent,
            },
          ),
          backgroundColor: switch (step.status) {
            RegistrationStatusEnum.complete => AppColors.green,
            RegistrationStatusEnum.incomplete => AppColors.white15,
            _ => AppColors.transparent,
          },
          foregroundColor: AppColors.transparent,
        ),
        child: step.status != RegistrationStatusEnum.complete
            ? Text(
                step.stepIndex.toString(),
                textAlign: TextAlign.center,
                style: AppFonts.golosTextMedium(
                  16,
                  step.status == RegistrationStatusEnum.progress ? AppColors.white : AppColors.blue01,
                ),
              )
            : const Icon(Icons.check, color: AppColors.white),
      ),
    );
  }
}
