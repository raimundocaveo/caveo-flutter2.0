import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

class RequestButton extends StatelessWidget {
  const RequestButton({
    super.key,
    required this.label,
    required this.isLoading,
    required this.onPressed,
    this.backgroundColor = AppColors.blue,
  });

  final String label;
  final bool isLoading;
  final Color backgroundColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        fixedSize: const Size.fromHeight(48),
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
      child: isLoading
          ? const Padding(
              padding: EdgeInsets.all(8),
              child: FittedBox(
                child: CircularProgressIndicator(
                  color: AppColors.white,
                  strokeWidth: 5,
                ),
              ),
            )
          : Text(
              label,
              style: AppFonts.golosTextSemiBold(18, isLoading ? AppColors.darkGrey : AppColors.white),
            ),
    );
  }
}
