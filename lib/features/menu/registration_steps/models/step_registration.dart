import 'package:flutter/material.dart';

import 'registration_status_enum.dart';

class StepRegistration {
  String stepIndex;
  String icon;
  String name;
  String title;
  String? description;
  RegistrationStatusEnum status;
  List<StepRegistration>? subSteps;

  StepRegistration.fromMap(Map<String, dynamic> map)
      : stepIndex = map['step'].toString(),
        icon = map['icon'],
        name = map['name'],
        title = map['title'],
        description = map['description'],
        status = RegistrationStatusEnum.fromIndex(map['status']),
        subSteps = map['substeps'] != null
            ? StepRegistration.fromMapList(map['substeps'])
            : null;

  static List<StepRegistration> fromMapList(List<dynamic> maps) {
    return maps.map((map) => StepRegistration.fromMap(map)).toList();
  }
}

extension StepRegistrations on List<StepRegistration> {
  int get countCompleteRegistrations {
    return where((registration) =>
        registration.status == RegistrationStatusEnum.complete).length;
  }

  int? get currentStepIndex {
    final currentIndex =
        indexWhere((step) => step.status == RegistrationStatusEnum.progress);
    return currentIndex != -1 ? currentIndex : null;
  }

  int get lastStepIndex {
    return indexWhere((step) => step == last);
  }
}

extension WidgetListExtensions on List<Widget> {
  List<Widget> separated(Widget separator) {
    if (isEmpty) return [];
    return [
      for (int i = 0; i < length; i++) ...[
        this[i],
        if (i < length - 1) separator,
      ]
    ];
  }
}
