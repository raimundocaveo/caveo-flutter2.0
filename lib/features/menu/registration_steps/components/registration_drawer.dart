import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/utils/localize.dart';
import '../models/step_registration.dart';
import 'registration_steps_summary.dart';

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

    return Scaffold(
        backgroundColor: Tokens.colors.darkBackground.s500,
        body: GradientBackground(
          child: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  UnconstrainedBox(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () {
                        context.pop();
                      },
                      style: IconButton.styleFrom(
                          backgroundColor: AppColors.transparentWhite),
                      icon: const Icon(Icons.close, color: AppColors.white),
                    ),
                  ),
                  const SizedBox(height: 16),
                  RegistrationStepsSummary(
                    title: l10n.registrationStepsChoseAStepLabel,
                    steps: steps,
                    onTap: (stepIndex) {
                      onTapStep.call(stepIndex);
                      context.pop();
                    },
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
