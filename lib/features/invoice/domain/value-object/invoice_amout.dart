import '../validator/invoice_amount.validator.dart';

class InvoiceAmountValueObject {
  double value;

  InvoiceAmountValueObject._(this.value);

  factory InvoiceAmountValueObject.create(double value) {
    final validator = InvoiceAmoutValidator();
    final result = validator.validate(value);
    if (!result.isValid) {
      throw ArgumentError(result.exceptions.first.message);
    }
    return InvoiceAmountValueObject._(value);
  }
}
