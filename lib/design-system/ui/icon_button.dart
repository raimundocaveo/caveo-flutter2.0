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
            MaterialStateProperty.all(getButtonStyle().backgroundColor),
        foregroundColor: MaterialStateProperty.all(getButtonStyle().textColor),
        shape: MaterialStateProperty.all(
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
