import 'package:flutter/material.dart';

import '../application_colors.dart';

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

  static const BoxDecoration decorationCircular = BoxDecoration(
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(16),
    ),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.topRight,
      colors: [ApplicationColors.baseBlue01, ApplicationColors.baseBlue02],
    ),
  );

  static const BoxDecoration decorationCard = BoxDecoration(
    borderRadius: BorderRadius.all(Radius.circular(6)),
    color: ApplicationColors.whiteDown,
  );

  static BoxDecoration topBottomGradient() {
    return const BoxDecoration(
      gradient: LinearGradient(
        stops: [0.5, 1.0],
        end: Alignment.topRight,
        begin: Alignment.bottomLeft,
        colors: [
          ApplicationColors.baseBlue02,
          ApplicationColors.baseBlue02,
        ],
      ),
      borderRadius: BorderRadius.all(Radius.circular(8)),
    );
  }

  static BoxDecoration topBottomBlueGradient() {
    return const BoxDecoration(
      gradient: LinearGradient(
        stops: [0.5, 1.0],
        end: Alignment.topRight,
        begin: Alignment.bottomLeft,
        colors: [
          ApplicationColors.greenMainButton01,
          ApplicationColors.greenMainButton02,
        ],
      ),
      borderRadius: BorderRadius.all(Radius.circular(8)),
    );
  }
}
