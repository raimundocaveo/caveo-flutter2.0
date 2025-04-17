import 'package:flutter/material.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/svg_viewer.dart';
import 'onboarding_body_widget.dart';
import 'onboarding_header_widget.dart';
import 'onboarding_help_button.dart';
import 'onboarding_profile_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnboardingHeaderWidget(
        leading: const Padding(
            padding: EdgeInsets.only(left: 16, top: 8, bottom: 8),
            child: OnboardingProfileButton()),
        title: const SvgViewer(
          assetPath: Constants.icCaveoLogoPath,
          color: Color(0xFF65E07C),
          height: 35,
          width: 35,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OnboardingHelpButton(),
          )
        ],
      ),
      body: OnboardingBodyWidget(
        content: [
          ButtonWidget(
            text: 'Teste',
            onPressed: () {},
            isLoading: true,
            isDisabled: true,
          ),
        ],
      ),
    );
  }
}
