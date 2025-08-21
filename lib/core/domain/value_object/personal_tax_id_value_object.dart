import 'package:lucid_validation/lucid_validation.dart';

import '../validator/personal_tax_id_validator.dart';

class PersonalTaxIdValueObject {
  final String value;

  PersonalTaxIdValueObject._(this.value);

  ValidationResult validate() {
    final validator = PersonalTaxIdValidator();
    final result = validator.validate(value);
    return result;
  }

  factory PersonalTaxIdValueObject.create(String value) {
    final instance = PersonalTaxIdValueObject._(value);
    final validate = instance.validate();

    if (!PersonalTaxIdValidator().validate(value).isValid) {
      throw ArgumentError(validate.exceptions.first.message.toString());
    }

    return PersonalTaxIdValueObject._(value);
  }

  String get formattedValue {
    // Assuming the value is a CPF, format it as '###.###.###-##'
    return value.replaceAllMapped(RegExp(r'(\d{3})(\d{3})(\d{3})(\d{2})'),
        (Match m) {
      return '${m[1]}.${m[2]}.${m[3]}-${m[4]}';
    });
  }

  factory PersonalTaxIdValueObject.empty() {
    return PersonalTaxIdValueObject._('');
  }
}
