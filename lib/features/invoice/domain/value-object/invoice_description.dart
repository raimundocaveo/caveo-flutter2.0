import '../validator/invoice_description.validator.dart';

class InvoiceDescriptionValueObject {
  String description;

  InvoiceDescriptionValueObject._(this.description);

  factory InvoiceDescriptionValueObject.create(String description) {
    final result = InvoiceDescriptionValidator().validate(description);

    if (!result.isValid) {
      throw ArgumentError(result.exceptions.first.message.toString());
    }

    return InvoiceDescriptionValueObject._(description);
  }

  static InvoiceDescriptionValueObject empty() {
    return InvoiceDescriptionValueObject._('');
  }
}
