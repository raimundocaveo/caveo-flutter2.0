import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class CustomErrorSnackBar extends StatelessWidget {
  final String text;

  const CustomErrorSnackBar({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        children: [
          const Stack(
            children: [
              Icon(Icons.circle, color: AppColors.white),
              Icon(Icons.error, color: AppColors.red),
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
