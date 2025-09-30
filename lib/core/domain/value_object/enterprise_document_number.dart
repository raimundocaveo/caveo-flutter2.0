import '../validator/enterprise_document_number_validator.dart';

class EnterpriseDocumentNumberValueObject {
  final String value;

  EnterpriseDocumentNumberValueObject._(this.value);

  factory EnterpriseDocumentNumberValueObject.create(String value) {
    if (value.isEmpty ||
        !EnterpriseDocumentNumberValidator().validate(value).isValid) {
      throw ArgumentError('Invalid enterprise document number format');
    }
    return EnterpriseDocumentNumberValueObject._(value);
  }

  factory EnterpriseDocumentNumberValueObject.safeCreate(String? value) {
    try {
      if (value == null || value.isEmpty) {
        return EnterpriseDocumentNumberValueObject.empty();
      }
      return EnterpriseDocumentNumberValueObject.create(value);
    } on ArgumentError catch (_) {
      return EnterpriseDocumentNumberValueObject.empty();
    }
  }

  factory EnterpriseDocumentNumberValueObject.empty() {
    return EnterpriseDocumentNumberValueObject._('');
  }

  String get formattedValue {
    final unmasked = EnterpriseDocumentNumberValueObject._(value);

    if (unmasked.value.isEmpty) {
      return 'N/A';
    }

    return '${unmasked.unformattedValue.substring(0, 2)}.${unmasked.unformattedValue.substring(2, 5)}.${unmasked.unformattedValue.substring(5, 8)}/${unmasked.unformattedValue.substring(8, 12)}-${unmasked.unformattedValue.substring(12, 14)}';
  }

  String get unformattedValue {
    final exp = RegExp(r'\D');
    return value.replaceAll(exp, '');
  }

  bool isValid() {
    final validator = EnterpriseDocumentNumberValidator();
    return validator.validate(value).isValid;
  }
}
