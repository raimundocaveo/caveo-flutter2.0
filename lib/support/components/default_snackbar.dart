import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class DefaultSnackBar {
  static SnackBar message(String message) {
    return SnackBar(
      content: Text(
        message,
        style: AppFonts.golosTextRegular(16, AppColors.waterGrey),
      ),
      margin: const EdgeInsets.all(20),
      behavior: SnackBarBehavior.floating,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    );
  }
}
