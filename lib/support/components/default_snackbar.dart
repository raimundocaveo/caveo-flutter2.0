import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class DefaultSnackBar {
  static SnackBar message(String message) {
    return SnackBar(
      content: Text(
        message,
        style: ApplicationTypography.segoeRegular(16, ApplicationColors.waterGrey),
      ),
      margin: const EdgeInsets.all(20),
      behavior: SnackBarBehavior.floating,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    );
  }
}
