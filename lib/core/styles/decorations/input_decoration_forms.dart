import 'package:flutter/material.dart';

import '../colors/colors_app.dart';

class InputDecorationForms {
  static final InputDecoration outlineInputDecoration = InputDecoration(
    contentPadding: const EdgeInsets.only(left: 10),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColorsApp.baseBlue01, width: 2),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColorsApp.lightGrey),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColorsApp.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: ColorsApp.error),
    ),
  );

  static const InputDecoration inputDecorationUnderline = InputDecoration(
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ColorsApp.baseBlue01),
    ),
    border: UnderlineInputBorder(
      borderSide: BorderSide(color: Color(0xff999999)),
    ),
    errorBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ColorsApp.error),
    ),
    focusedErrorBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: ColorsApp.error),
    ),
  );
}
