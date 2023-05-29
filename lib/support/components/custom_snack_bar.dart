import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class CustomSnackBar extends StatelessWidget {
  final String text;
  const CustomSnackBar({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        children: [
          const Stack(
            children: [
              Icon(Icons.circle, color: AppColors.white),
              Icon(Icons.check_circle, color: AppColors.green),
            ],
          ),
          const SizedBox(width: 9),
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
