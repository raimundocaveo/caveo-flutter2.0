import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class BankingLegend extends StatelessWidget {
  final Color color;
  final String label;
  final Color? filledColor;
  final double? circleRadius;

  const BankingLegend({
    super.key,
    this.filledColor,
    required this.color,
    required this.label,
    this.circleRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: filledColor,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
        children: [
          Container(
            width: circleRadius,
            height: circleRadius,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(100),
            ),
          ),
          const SizedBox(width: 8),
          Text(label, style: AppFonts.golosTextMedium(13, AppColors.grey))
        ],
      ),
      ),
    );
  }
}
