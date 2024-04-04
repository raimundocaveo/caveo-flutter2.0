import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';

enum RegistrationStatusEnum {
  incomplete,
  progress,
  complete;

  static RegistrationStatusEnum fromIndex(int index) {
    return RegistrationStatusEnum.values.elementAt(index);
  }

  IconData get icon {
    return switch (this) {
      RegistrationStatusEnum.complete => Icons.check_circle,
      RegistrationStatusEnum.progress => Icons.circle_outlined,
      RegistrationStatusEnum.incomplete => Icons.circle_outlined,
    };
  }

  Color get foregroundColor {
    return switch (this) {
      RegistrationStatusEnum.complete => AppColors.green,
      RegistrationStatusEnum.progress => AppColors.white07,
      RegistrationStatusEnum.incomplete => AppColors.yellow,
    };
  }

  Color get backgroundColor {
    if (this == RegistrationStatusEnum.progress) {
      return AppColors.blueHighlight;
    }
    return AppColors.blueLight;
  }

  Border get border {
    if (this == RegistrationStatusEnum.progress) {
      return Border(
        left: BorderSide(width: 4, color: foregroundColor),
        top: BorderSide(color: foregroundColor),
        bottom: BorderSide(color: foregroundColor),
        right: BorderSide(color: foregroundColor),
      );
    }
    return Border(left: BorderSide(width: 4, color: foregroundColor));
  }
}
