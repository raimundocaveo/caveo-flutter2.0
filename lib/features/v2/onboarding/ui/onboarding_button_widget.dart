import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

enum ButtonVariant { primary, success, secondary }

class OnboardingButtonStyle {
  final Color backgroundColor;
  final Color textColor;
  final BorderSide borderSide;

  const OnboardingButtonStyle({
    required this.backgroundColor,
    required this.textColor,
    required this.borderSide,
  });
}

class OnboardingButtonWidget extends StatelessWidget {
  // Button properties
  final ButtonVariant variant;
  final String text;
  final VoidCallback? onPressed;
  final bool isFill;
  final bool isDisabled;
  final bool isLoading;

  const OnboardingButtonWidget({
    super.key,
    this.variant = ButtonVariant.primary,
    required this.text,
    required this.onPressed,
    this.isFill = true,
    this.isDisabled = false,
    this.isLoading = false,
  });

  OnboardingButtonStyle _getButtonStyle() {
    if (isDisabled || isLoading) {
      return OnboardingButtonStyle(
        backgroundColor: Tokens.colors.neutral.s200,
        textColor: Tokens.colors.neutral.s400,
        borderSide: BorderSide.none,
      );
    }

    switch (variant) {
      case ButtonVariant.primary:
        return isFill
            ? OnboardingButtonStyle(
                backgroundColor: Tokens.colors.brand.s700,
                textColor: Colors.white,
                borderSide: BorderSide.none,
              )
            : OnboardingButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Tokens.colors.brand.s700,
                borderSide: BorderSide(
                  color: Tokens.colors.brand.s700,
                  width: 2,
                ),
              );

      case ButtonVariant.success:
        return isFill
            ? OnboardingButtonStyle(
                backgroundColor: Tokens.colors.success.s500,
                textColor: Colors.white,
                borderSide: BorderSide.none,
              )
            : OnboardingButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Tokens.colors.success.s500,
                borderSide: BorderSide(
                  color: Tokens.colors.success.s500,
                  width: 2,
                ),
              );

      case ButtonVariant.secondary:
        return isFill
            ? OnboardingButtonStyle(
                backgroundColor: Tokens.colors.neutral.s100,
                textColor: Tokens.colors.neutral.s800,
                borderSide: BorderSide.none,
              )
            : OnboardingButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Tokens.colors.neutral.s800,
                borderSide: BorderSide(
                  color: Tokens.colors.neutral.s800,
                  width: 2,
                ),
              );
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonStyle = _getButtonStyle();

    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: buttonStyle.backgroundColor,
        side: buttonStyle.borderSide,
        minimumSize: const Size(64, 36),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      onPressed: isDisabled || isLoading ? null : onPressed,
      child: isLoading
          ? const CircularProgressIndicator()
          : Text(
              text,
              style: TextStyle(
                color: buttonStyle.textColor,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
    );
  }
}
