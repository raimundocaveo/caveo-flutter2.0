import 'package:flutter/material.dart';

import '../styles/app_colors.dart';

enum OnboardingColors {
  white('Branco', AppColors.white),
  green('Verde', AppColors.green);

  final String colorName;
  final Color color;

  const OnboardingColors(this.colorName, this.color);
}
