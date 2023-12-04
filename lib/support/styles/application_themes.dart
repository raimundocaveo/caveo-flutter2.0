import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';
import 'application_colors.dart';

class ApplicationThemes {
  static final theme = ThemeData(
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        splashFactory: NoSplash.splashFactory,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        fixedSize: const Size.fromHeight(50),
        foregroundColor: ApplicationColors.baseBlue01,
        textStyle: AppFonts.golosTextSemiBold(17, AppColors.darkGrey),
        backgroundColor: ApplicationColors.waterGrey02,
        side: const BorderSide(color: ApplicationColors.baseBlue01),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
      ),
    ),
    popupMenuTheme: const PopupMenuThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
    ),
    inputDecorationTheme: InputDecorationTheme(
      errorStyle: AppFonts.golosTextMedium(14, AppColors.red),
    ),
    primaryColor: ApplicationColors.baseBlue01,
    focusColor: ApplicationColors.lightRed,
    disabledColor: ApplicationColors.black66,
    fontFamily: 'Segoe',
    canvasColor: ApplicationColors.white,
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: ApplicationColors.white,
      titleTextStyle: AppFonts.golosTextMedium(18, AppColors.white),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      elevation: 5,
      shape: CircleBorder(),
    ),
    colorScheme: ColorScheme.fromSwatch()
        .copyWith(background: ApplicationColors.white)
        .copyWith(error: ApplicationColors.lightRed),
    tabBarTheme: TabBarTheme(
      labelColor: AppColors.blue01,
      labelPadding: const EdgeInsets.symmetric(horizontal: 20),
      indicatorColor: AppColors.baseBlue01,
      labelStyle: AppFonts.golosTextBold(14, AppColors.blue01),
      unselectedLabelColor: AppColors.lightGrey,
      unselectedLabelStyle: AppFonts.golosTextMedium(14, AppColors.lightGrey),
    ),
  );
}
