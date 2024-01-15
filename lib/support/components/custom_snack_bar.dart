import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class CustomSnackBar extends StatelessWidget {
  final String text;
  final Widget? icon;

  const CustomSnackBar({super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        children: [
          Stack(
            children: [
              const Icon(Icons.circle, color: AppColors.white),
              icon ?? const Icon(Icons.check_circle, color: AppColors.green),
            ],
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppFonts.golosTextRegular(14, AppColors.white),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
