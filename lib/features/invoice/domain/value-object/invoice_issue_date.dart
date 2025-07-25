import '../validator/invoice_issue_date.validator.dart';

class InvoiceIssueDateValueObject {
  DateTime issueDate;

  InvoiceIssueDateValueObject._(this.issueDate);

  factory InvoiceIssueDateValueObject.create(DateTime date) {
    final validator = InvoiceIssueDateValidator();

    final result = validator.validate(date);
    if (!result.isValid) {
      throw ArgumentError(result.exceptions.first.message);
    }
    return InvoiceIssueDateValueObject._(date);
  }
}
