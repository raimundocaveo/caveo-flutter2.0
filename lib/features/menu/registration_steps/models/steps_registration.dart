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
}

class StepsRegistration {
  RegistrationStepEnum registrationEnum;
  String icon;
  String name;
  String title;
  String? description;
  RegistrationStatusEnum registrationStatus;
  List<SubStepRegistration> subSteps;

  StepsRegistration.fromMap(Map<String, dynamic> map)
      : registrationEnum = RegistrationStepEnum.fromIndex(map['step']),
        icon = map['icon'],
        name = map['name'],
        title = map['title'],
        description = map['description'],
        registrationStatus = RegistrationStatusEnum.fromIndex(map['status']),
        subSteps = SubStepRegistration.fromMapList(map['steps']);

  static List<StepsRegistration> fromMapList(List<dynamic> maps) {
    return maps.map((map) => StepsRegistration.fromMap(map)).toList();
  }
}

class SubStepRegistration {
  RegistrationStepEnum registrationEnum;
  String icon;
  String name;
  String title;
  String? description;
  RegistrationStatusEnum registrationStatus;

  SubStepRegistration.fromMap(Map<String, dynamic> map)
      : registrationEnum = RegistrationStepEnum.fromIndex(map['step']),
        icon = map['icon'],
        name = map['name'],
        title = map['title'],
        description = map['description'],
        registrationStatus = RegistrationStatusEnum.fromIndex(map['status']);

  static List<SubStepRegistration> fromMapList(List<dynamic> maps) {
    return maps.map((map) => SubStepRegistration.fromMap(map)).toList();
  }
}
