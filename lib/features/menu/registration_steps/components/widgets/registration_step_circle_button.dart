import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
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
      aspectRatio: 1.0,
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          OutlinedButton(
            onPressed: didTap,
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: const CircleBorder(),
              side: BorderSide(
                width: 2,
                color: step.status == RegistrationStatusEnum.progress ? AppColors.white : AppColors.transparent,
              ),
              backgroundColor: switch (step.status) {
                RegistrationStatusEnum.complete => AppColors.green,
                RegistrationStatusEnum.incomplete => AppColors.white15,
                RegistrationStatusEnum.progress => AppColors.transparent,
              },
              foregroundColor: AppColors.transparent,
            ),
            child: Text(
              step.stepIndex.toString(),
              textAlign: TextAlign.center,
              style: AppFonts.golosTextMedium(
                16,
                step.status == RegistrationStatusEnum.incomplete ? AppColors.blue01 : AppColors.white,
              ),
            ),
          ),
          Visibility(
            visible: step.status == RegistrationStatusEnum.complete,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppColors.white,
              ),
              child: Icon(
                Icons.check_rounded,
                size: 16,
                color: Tokens.colors.brandGreen.s500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
