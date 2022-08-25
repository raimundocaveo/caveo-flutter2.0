import 'package:flutter/material.dart';

import 'application_typography.dart';

class ApplicationThemes {
  static final ThemeData theme = ThemeData(
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        fixedSize: const Size.fromHeight(50),
        primary: const Color.fromRGBO(0, 56, 151, 1),
        textStyle: ApplicationTypography.segoeSemiBold(17),
        backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
        side: const BorderSide(color: Color.fromRGBO(0, 56, 151, 1)),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
      ),
    ),
  );
}
