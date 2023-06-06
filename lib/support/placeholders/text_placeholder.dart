import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class TextPlaceholder extends StatelessWidget {
  final String title;
  final String message;

  const TextPlaceholder({super.key, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppFonts.golosTextMedium(18, AppColors.darkGrey04),
        ),
        const SizedBox(height: 20),
        Text(
          message,
          textAlign: TextAlign.center,
          style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
        ),
      ],
    );
  }
}
