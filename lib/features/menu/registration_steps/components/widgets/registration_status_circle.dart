import 'package:flutter/material.dart';

import '../../../../../support/styles/app_colors.dart';

class RegistrationStatusCircle extends StatelessWidget {
  final bool isChecked;
  final Color backgroundColor;
  final Color borderColor;

  const RegistrationStatusCircle({
    super.key,
    required this.borderColor,
    required this.backgroundColor,
    this.isChecked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: borderColor),
        borderRadius: BorderRadius.circular(100),
        color: backgroundColor,
      ),
      child: Visibility(
        visible: isChecked,
        child: const Icon(Icons.check, color: AppColors.white),
      ),
    );
  }
}
