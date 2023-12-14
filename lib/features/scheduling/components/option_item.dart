import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

class OptionItem extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final String? resultLabel;
  final Widget? child;

  const OptionItem({super.key, required this.label, this.resultLabel, this.onTap, this.child});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: ApplicationColors.lightBlue,
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Expanded(
              flex: 5,
              child: Text(
                label,
                style: AppFonts.golosTextMedium(
                  14,
                  AppColors.darkGrey,
                ),
              ),
            ),
            const Spacer(),
            child != null ? child! : _selectResultLabel(),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }

  Widget _selectResultLabel() {
    if (resultLabel == null) {
      return const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 18,
      );
    }

    return Row(
      children: [
        Text(
          resultLabel ?? '',
          style: AppFonts.golosTextMedium(14, AppColors.black),
        ),
        const SizedBox(width: 8),
        const Icon(
          Icons.check_rounded,
          color: AppColors.green,
        )
      ],
    );
  }
}
