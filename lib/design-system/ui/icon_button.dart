import 'package:flutter/material.dart';
import 'button.dart' as button_widget;

class IconButtonWidget extends button_widget.ButtonWidget {
  const IconButtonWidget({
    super.key,
    required super.onPressed,
    required super.icon,
    super.isLoading,
    super.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: ButtonStyle(
        backgroundColor:
            WidgetStateProperty.all(getButtonStyle().backgroundColor),
        foregroundColor: WidgetStateProperty.all(getButtonStyle().textColor),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
            side: getButtonStyle().borderSide,
          ),
        ),
      ),
      icon: isLoading
          ? SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  getButtonStyle().textColor,
                ),
              ),
            )
          : icon!,
      onPressed: isDisabled ? null : onPressed,
    );
  }
}
