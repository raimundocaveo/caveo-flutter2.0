import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

class RoundedButton extends StatelessWidget {
  final String label;
  final bool isDisabled;
  final VoidCallback onTap;

  const RoundedButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isDisabled ? null : onTap,
      child: Container(
        height: 50,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: isDisabled ? ApplicationColors.grey03 : ApplicationColors.blue,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Center(
          child: Text(
            label,
            style: AppFonts.golosTextSemiBold(
              18,
              isDisabled ? AppColors.darkGrey : AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
