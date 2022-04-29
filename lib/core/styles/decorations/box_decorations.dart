import 'package:flutter/material.dart';

import '../colors/colors_app.dart';

class BoxDecorationApp {
  static const BoxDecoration containerTopRounded = BoxDecoration(
    color: ColorsApp.backgroundColor,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(15.0),
      topRight: Radius.circular(15.0),
    ),
  );

  static const BoxDecoration baseGradientBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.topRight,
      colors: [ColorsApp.baseBlue01, ColorsApp.baseBlue02],
    ),
  );
}
