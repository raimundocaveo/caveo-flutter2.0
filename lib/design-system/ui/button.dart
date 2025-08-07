import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';

enum ButtonVariant { primary, success, secondary, error, ghost }

class ButtonStyle {
  final Color backgroundColor;
  final Color textColor;
  final BorderSide borderSide;

  const ButtonStyle({
    required this.backgroundColor,
    required this.textColor,
    required this.borderSide,
  });
}

class ButtonWidget extends StatelessWidget {
  // Button properties
  final ButtonVariant variant;
  final String text;
  final VoidCallback? onPressed;
  final bool isFill;
  final bool isDisabled;
  final bool isLoading;
  final Widget? icon;
  final double? iconSize;
  final bool? isInverted;

  const ButtonWidget({
    super.key,
    this.variant = ButtonVariant.primary,
    required this.text,
    required this.onPressed,
    this.isFill = true,
    this.isDisabled = false,
    this.isLoading = false,
    this.icon,
    this.iconSize = 20,
    this.isInverted = false,
  });

  ButtonStyle _getButtonStyle() {
    // If button is disabled, return disabled style regardless of variant
    if (isDisabled) {
      return ButtonStyle(
        backgroundColor: Tokens.colors.neutral.s200,
        textColor: Tokens.colors.neutral.s400,
        borderSide: BorderSide.none,
      );
    }

    // Active button styles based on variant and isFill property
    switch (variant) {
      case ButtonVariant.primary:
        return isFill
            ? ButtonStyle(
                backgroundColor: Tokens.colors.brand.s700,
                textColor: Colors.white,
                borderSide: BorderSide.none,
              )
            : ButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Tokens.colors.brand.s700,
                borderSide: BorderSide(
                  color: Tokens.colors.brand.s700,
                ),
              );

      case ButtonVariant.success:
        return isFill
            ? ButtonStyle(
                backgroundColor: Tokens.colors.success.s500,
                textColor: Colors.white,
                borderSide: BorderSide.none,
              )
            : ButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Tokens.colors.success.s500,
                borderSide: BorderSide(
                  color: Tokens.colors.success.s500,
                  width: 2,
                ),
              );

      case ButtonVariant.secondary:
        return isFill
            ? ButtonStyle(
                backgroundColor: Tokens.colors.neutral.s100,
                textColor: Tokens.colors.neutral.s800,
                borderSide: BorderSide.none,
              )
            : ButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Tokens.colors.lightBackground.s500,
                borderSide: BorderSide(
                  color: Tokens.colors.lightBackground.s500,
                  width: 1,
                ),
              );

      case ButtonVariant.error:
        return isFill
            ? ButtonStyle(
                backgroundColor: Tokens.colors.error.s500,
                textColor: Tokens.colors.neutralLight.s50,
                borderSide: BorderSide.none,
              )
            : ButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Tokens.colors.error.s500,
                borderSide: BorderSide(
                  color: Tokens.colors.error.s500,
                ),
              );

      case ButtonVariant.ghost:
        return isInverted == false
            ? const ButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Color(0xFF354352),
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
              )
            : const ButtonStyle(
                backgroundColor: Colors.transparent,
                textColor: Color(0xFFFFFFFF),
                borderSide: BorderSide(
                  color: Colors.transparent,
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
        minimumSize: const Size(double.infinity, 36),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      onPressed: isDisabled ? null : onPressed,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (!isLoading)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  text,
                  style: Tokens.typography.heading02Medium.copyWith(
                    color: buttonStyle.textColor,
                  ),
                ),
                if (icon != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: IconTheme(
                      data: IconThemeData(
                        color: buttonStyle.textColor,
                        size: iconSize,
                      ),
                      child: icon!,
                    ),
                  ),
              ],
            ),
          if (isLoading)
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor:
                    AlwaysStoppedAnimation<Color>(buttonStyle.textColor),
              ),
            ),
        ],
      ),
    );
  }
}
