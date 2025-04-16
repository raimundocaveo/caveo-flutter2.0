import 'package:flutter/material.dart';

enum ButtonVariant { primary, success, secondary }

class OnboardingButtonWidget extends StatelessWidget {
  final ButtonVariant variant;
  final String text;
  final VoidCallback onPressed;
  final bool isFill;

  const OnboardingButtonWidget(
      {super.key,
      required this.variant,
      required this.text,
      required this.onPressed,
      this.isFill = true});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = Colors.transparent;
    Color textColor = Colors.black;
    BorderSide borderSide = BorderSide.none;

    switch (variant) {
      case ButtonVariant.primary:
        textColor = const Color(0xFF1D4ED8);
        if (isFill) {
          backgroundColor = const Color(0xFF1D4ED8);
          textColor = Colors.white;
        } else {
          borderSide = BorderSide(color: const Color(0xFF1D4ED8), width: 2);
        }
        break;
      case ButtonVariant.success:
        textColor = const Color(0xFF22C55E);
        if (isFill) {
          backgroundColor = const Color(0xFF22C55E);
          textColor = Colors.white;
        } else {
          borderSide = BorderSide(color: const Color(0xFF22C55E), width: 2);
        }
        break;
      case ButtonVariant.secondary:
        textColor = const Color(0xFFF3F4F6);
        if (isFill) {
          backgroundColor = const Color(0xFFF3F4F6);
          textColor = Color(0xFF1F2937);
        } else {
          borderSide = BorderSide(color: const Color(0xFFF3F4F6), width: 2);
        }
        break;
    }

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: backgroundColor,
        side: borderSide,
        minimumSize: const Size(64, 36),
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
