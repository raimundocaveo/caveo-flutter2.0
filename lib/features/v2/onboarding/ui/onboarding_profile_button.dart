import 'package:flutter/material.dart';
import 'onboarding_logout_bottomsheet_widget.dart';

class OnboardingProfileButton extends StatelessWidget {
  const OnboardingProfileButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: const ButtonStyle(
        backgroundColor: WidgetStatePropertyAll<Color>(Color(0xFFF3F4F6)),
      ),
      onPressed: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          elevation: 0,
          builder: (_) {
            return const OnboardingLogoutBottomsheetWidget();
          },
        );
      },
      icon: const Icon(
        Icons.person_outline,
        color: Color(0xFF6B7280),
      ),
    );
  }
}
