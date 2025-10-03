import 'package:lucid_validation/lucid_validation.dart';

import '../validator/natural_person_tax_id_validator.dart';

class NaturalPersonTaxIdValueObject {
  final String value;

  NaturalPersonTaxIdValueObject._(this.value);

  ValidationResult validate() {
    final validator = NaturalPersonTaxIdValidator();
    final result = validator.validate(value);
    return result;
  }

  factory NaturalPersonTaxIdValueObject.create(String value) {
    final instance = NaturalPersonTaxIdValueObject._(value);
    final validate = instance.validate();

    if (!NaturalPersonTaxIdValidator().validate(value).isValid) {
      throw ArgumentError(validate.exceptions.first.message.toString());
    }

    return NaturalPersonTaxIdValueObject._(value);
  }

  factory NaturalPersonTaxIdValueObject.safeCreate(String value) {
    try {
      return NaturalPersonTaxIdValueObject.create(value);
    } on Object catch (_) {
      return NaturalPersonTaxIdValueObject.empty();
    }
  }

  String get formattedValue {
    return value.replaceAllMapped(RegExp(r'(\d{3})(\d{3})(\d{3})(\d{2})'),
        (Match m) {
      return '${m[1]}.${m[2]}.${m[3]}-${m[4]}';
    });
  }

  String get unformattedValue {
    return value.replaceAll(RegExp(r'\D'), '');
  }

  factory NaturalPersonTaxIdValueObject.empty() {
    return NaturalPersonTaxIdValueObject._('');
  }
}
