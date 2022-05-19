import 'package:flutter/material.dart';

import '../../../support/styles/colors/application_colors.dart';

class InputDecorationForms {
  static final InputDecoration outlineInputDecoration = InputDecoration(
    contentPadding: const EdgeInsets.only(left: 10),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ApplicationColors.baseBlue01, width: 2),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ApplicationColors.lightGrey),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ApplicationColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ApplicationColors.error),
    ),
  );

  static const InputDecoration inputDecorationUnderline = InputDecoration(
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ApplicationColors.baseBlue01),
    ),
    border: UnderlineInputBorder(
      borderSide: BorderSide(color: ApplicationColors.iconGreyColor),
    ),
    errorBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ApplicationColors.error),
    ),
    focusedErrorBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ApplicationColors.error),
    ),
  );
}
