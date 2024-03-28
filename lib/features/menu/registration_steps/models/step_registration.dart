import 'package:flutter/material.dart';

import '../../../../support/styles/app_colors.dart';

enum RegistrationStepEnum {
  step0,
  step1,
  step2,
  step3,
  step4,
  step5,
  step6,
  step7;

  static RegistrationStepEnum fromIndex(int index) {
    return RegistrationStepEnum.values.elementAt(index);
  }
}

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

  Color get color {
    return switch (this) {
      RegistrationStatusEnum.complete => AppColors.green,
      RegistrationStatusEnum.progress => AppColors.white07,
      RegistrationStatusEnum.incomplete => AppColors.yellow,
    };
  }
}

class StepRegistration {
  RegistrationStepEnum registrationEnum;
  String icon;
  String name;
  String title;
  String? description;
  RegistrationStatusEnum registrationStatus;
  List<SubStepRegistration>? subSteps;

  StepRegistration.fromMap(Map<String, dynamic> map)
      : registrationEnum = RegistrationStepEnum.fromIndex(map['step']),
        icon = map['icon'],
        name = map['name'],
        title = map['title'],
        description = map['description'],
        registrationStatus = RegistrationStatusEnum.fromIndex(map['status']),
        subSteps = map['substeps'] != null ? SubStepRegistration.fromMapList(map['substeps']) : null;

  static List<StepRegistration> fromMapList(List<dynamic> maps) {
    return maps.map((map) => StepRegistration.fromMap(map)).toList();
  }
}

class SubStepRegistration {
  double registrationIndex;
  String icon;
  String name;
  String title;
  String? description;
  RegistrationStatusEnum registrationStatus;

  SubStepRegistration.fromMap(Map<String, dynamic> map)
      : registrationIndex = map['step'],
        icon = map['icon'],
        name = map['name'],
        title = map['title'],
        description = map['description'],
        registrationStatus = RegistrationStatusEnum.fromIndex(map['status']);

  static List<SubStepRegistration> fromMapList(List<dynamic> maps) {
    return maps.map((map) => SubStepRegistration.fromMap(map)).toList();
  }
}

extension StepRegistrations on List<StepRegistration> {
  int get countCompleteRegistrations {
    return where((registration) => registration.registrationStatus == RegistrationStatusEnum.complete).length;
  }
}
