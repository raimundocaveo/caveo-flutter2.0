import 'package:flutter/material.dart';

class AppFonts {
  static TextStyle golosTextRegular(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'GolosText',
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle golosTextMedium(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'GolosText',
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle golosTextSemiBold(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'GolosText',
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle golosTextBold(double fontSize, Color color) {
    return TextStyle(
      color: color,
      fontSize: fontSize,
      fontFamily: 'GolosText',
      fontWeight: FontWeight.w700,
    );
  }
}
