import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class Legend extends StatelessWidget {
  final Color color;
  final String label;
  final Color? filledColor;

  const Legend({
    super.key,
    this.filledColor,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 124,
      height: 40,
      decoration: BoxDecoration(
        color: filledColor,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(width: 8),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          const SizedBox(width: 8),
          Text(label, style: AppFonts.golosTextMedium(13, AppColors.grey))
        ],
      ),
    );
  }
}
