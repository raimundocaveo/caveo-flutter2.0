import 'package:flutter/material.dart';

class OnboardingProfileButton extends StatelessWidget {
  const OnboardingProfileButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: const ButtonStyle(
        backgroundColor: MaterialStatePropertyAll<Color>(Color(0xFFF3F4F6)),
      ),
      onPressed: () {},
      icon: const Icon(
        Icons.person_outline,
        color: Color(0xFF6B7280),
      ),
    );
  }
}
