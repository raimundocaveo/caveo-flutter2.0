import '../validator/invoice_issue_date.validator.dart';

class InvoiceExpectedDateValueObject {
  DateTime value;

  InvoiceExpectedDateValueObject._(this.value);

  factory InvoiceExpectedDateValueObject.create(DateTime date) {
    final validator = InvoiceExpectedDateValidator();

    final result = validator.validate(date);
    if (!result.isValid) {
      throw ArgumentError(result.exceptions.first.message);
    }
    return InvoiceExpectedDateValueObject._(date);
  }

  factory InvoiceExpectedDateValueObject.empty() {
    return InvoiceExpectedDateValueObject._(DateTime.now());
  }
}
