import 'package:flutter/material.dart';

import '../colors/colors_app.dart';

class InputDecorationForms {
  static final InputDecoration outlineInputDecoration = InputDecoration(
    contentPadding: EdgeInsets.only(left: 10),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: ColorsApp.baseBlue01, width: 2),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color:  ColorsApp.lightGrey),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color:ColorsApp.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: ColorsApp.error),
    ),
  );
}
