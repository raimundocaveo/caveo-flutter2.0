import 'package:flutter/material.dart';

import '../../../support/styles/colors/application_colors.dart';

class BoxDecorationApp {
  static const BoxDecoration containerTopRounded = BoxDecoration(
    color: ApplicationColors.backgroundColor,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(15.0),
      topRight: Radius.circular(15.0),
    ),
  );

  static const BoxDecoration baseGradientBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.topRight,
      colors: [ApplicationColors.baseBlue01, ApplicationColors.baseBlue02],
    ),
  );
}
