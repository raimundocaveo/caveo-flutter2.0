import 'package:flutter/material.dart';

import 'application_colors.dart';
import 'application_typography.dart';

class ApplicationThemes {
  static final theme = ThemeData(
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          fixedSize: const Size.fromHeight(50),
          foregroundColor: ApplicationColors.baseBlue01,
          textStyle: ApplicationTypography.segoeSemiBoldDarkGray(17),
          backgroundColor: ApplicationColors.waterGray02,
          side: const BorderSide(color: ApplicationColors.baseBlue01),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
        ),
      ),
      popupMenuTheme: const PopupMenuThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        errorStyle: ApplicationTypography.errorStyle,
      ),
      primarySwatch: Colors.blue,
      primaryColor: ApplicationColors.baseBlue01,
      focusColor: ApplicationColors.lightRed,
      disabledColor: ApplicationColors.black66,
      fontFamily: 'Segoe',
      backgroundColor: ApplicationColors.white,
      errorColor: ApplicationColors.lightRed,
      canvasColor: ApplicationColors.white,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: ApplicationColors.white,
        titleTextStyle: ApplicationTypography.appbarText,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(elevation: 5));
}
