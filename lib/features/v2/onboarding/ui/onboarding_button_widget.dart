import 'package:flutter/material.dart';

enum ButtonVariant { primary, success, secondary }

class OnboardingButtonWidget extends StatelessWidget {
  final ButtonVariant variant;
  final String text;
  final VoidCallback onPressed;

  const OnboardingButtonWidget({
    super.key,
    required this.variant,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;

    switch (variant) {
      case ButtonVariant.primary:
        backgroundColor = const Color(0xFF1D4ED8);
        textColor = Colors.white;
        break;
      case ButtonVariant.success:
        backgroundColor = const Color(0xFF22C55E);
        textColor = Colors.white;
        break;
      case ButtonVariant.secondary:
        backgroundColor = Colors.white;
        textColor = const Color(0xFF1D4ED8);
        break;
    }

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor,
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
