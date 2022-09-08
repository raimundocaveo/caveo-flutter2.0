import 'package:flutter/material.dart';

import '../../support/styles/application_colors.dart';

class CaveoGradients {
  static BoxDecoration baseGradient(BuildContext context) {
    return BoxDecoration(
        gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.topRight,
      colors: [Theme.of(context).primaryColor, Theme.of(context).colorScheme.secondary],
    ));
  }

  static const BoxDecoration gradientBlue = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
      colors: [ApplicationColors.baseBlue01, ApplicationColors.baseBlue02],
    ),
  );
}
