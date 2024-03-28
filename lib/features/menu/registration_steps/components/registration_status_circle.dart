import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';
import '../models/step_registration.dart';

class RegistrationStatusCircle extends StatelessWidget {
  const RegistrationStatusCircle({
    super.key,
    required this.step,
  });

  final StepRegistration step;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: step.registrationStatus == RegistrationStatusEnum.complete
              ? AppColors.transparent
              : step.registrationStatus.color,
        ),
        borderRadius: BorderRadius.circular(100),
        color: step.registrationStatus == RegistrationStatusEnum.complete ? AppColors.green : AppColors.transparent,
      ),
      child: step.registrationStatus == RegistrationStatusEnum.complete
          ? const Icon(Icons.check, color: AppColors.white)
          : null,
    );
  }
}
