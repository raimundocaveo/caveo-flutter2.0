import 'package:flutter/material.dart';

import '../../design-system/tokens.dart';
import '../../support/styles/app_colors.dart';

class SkipButton extends StatelessWidget {
  final Function()? onPressed;
  final String label;
  final Color? textColor;

  const SkipButton(
      {super.key,
      required this.onPressed,
      this.label = 'Pular',
      this.textColor});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: Colors.black,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
      ),
      onPressed: onPressed,
      child: Text(label,
          style: Tokens.typography.heading02Medium
              .copyWith(color: textColor ?? AppColors.grey)),
    );
  }
}
