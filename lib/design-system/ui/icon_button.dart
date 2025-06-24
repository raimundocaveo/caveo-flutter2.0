import 'package:flutter/material.dart';

class IconButton extends StatelessWidget {
  final Icon icon;
  final VoidCallback onPressed;
  final double size;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool isDisabled;
  final bool isLoading;
  final Color? backgroundColor;

  const IconButton(
      {Key? key,
      required this.icon,
      required this.onPressed,
      this.size = 48.0,
      this.padding = const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
      this.borderRadius = 25.0,
      this.isDisabled = false,
      this.isLoading = false,
      this.backgroundColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isDisabled || isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        minimumSize: Size(size, size),
        padding: padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        alignment: Alignment.center,
      ),
      child: isLoading
          ? const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            )
          : icon,
    );
  }
}
