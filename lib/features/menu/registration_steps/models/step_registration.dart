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

extension SeparatedExtension<E> on List<E> {
  List<E> separated(E separator) {
    if (isEmpty) return [];
    return expand((e) sync* {
      yield e;
      if (e != last) yield separator;
    }).toList();
  }
}
