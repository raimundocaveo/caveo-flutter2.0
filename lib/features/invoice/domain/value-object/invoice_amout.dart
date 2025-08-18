import 'package:lucid_validation/lucid_validation.dart';

import '../validator/invoice_amount.validator.dart';

class InvoiceAmountValueObject {
  double value;

  InvoiceAmountValueObject._(this.value);

  ValidationResult validate() {
    final validator = InvoiceAmoutValidator();
    final result = validator.validate(value);
    return result;
  }

  factory InvoiceAmountValueObject.create(double value) {
    final instance = InvoiceAmountValueObject._(value);
    final validate = instance.validate();
    if (!validate.isValid) {
      throw ArgumentError(validate.exceptions.first.message.toString());
    }
    return InvoiceAmountValueObject._(value);
  }

  factory InvoiceAmountValueObject.empty() {
    return InvoiceAmountValueObject._(0.0);
  }
}
