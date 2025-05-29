import 'package:flutter/material.dart';
import '../../design-system/tokens.dart';

class PreviousButton extends StatelessWidget {
  final VoidCallback? onTap;
  const PreviousButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.arrow_back,
        color: Tokens.colors.darkBackground.s500,
      ),
      onPressed: onTap ?? () => Navigator.pop(context),
    );
  }
}
