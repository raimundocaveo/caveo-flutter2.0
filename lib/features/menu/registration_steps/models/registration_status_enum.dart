import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/utils/localize.dart';

enum RegistrationStatusEnum {
  incomplete,
  progress,
  complete;

  static RegistrationStatusEnum fromIndex(int index) {
    return RegistrationStatusEnum.values.elementAt(index);
  }

  String get title {
    final l10n = Localize.instance.l10n;

    return switch (this) {
      RegistrationStatusEnum.complete => l10n.registrationStepsCompleteLabel,
      RegistrationStatusEnum.progress => l10n.registrationStepsCurrentLabel,
      RegistrationStatusEnum.incomplete => l10n.registrationStepsRemainingLabel,
    };
  }

  Color get color {
    return switch (this) {
      RegistrationStatusEnum.complete => Tokens.colors.brandGreen.s500,
      RegistrationStatusEnum.progress => AppColors.white07,
      RegistrationStatusEnum.incomplete => AppColors.yellow,
    };
  }
}
