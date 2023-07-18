import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';

class OutlinedFilterButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final String selectGroup;

  const OutlinedFilterButton({super.key, required this.label, required this.onTap, required this.selectGroup});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        width: 104,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: ApplicationColors.transparent,
          border: Border.all(color: _selectColor()),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Center(
          child: Text(
            label,
            style: AppFonts.golosTextMedium(12, AppColors.lightGrey),
          ),
        ),
      ),
    );
  }

  Color _selectColor() {
    if (selectGroup == label) return ApplicationColors.green;

    return ApplicationColors.grey.withOpacity(0.5);
  }
}
