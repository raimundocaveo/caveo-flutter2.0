class InvoiceDescriptionValueObject {
  String description;

  InvoiceDescriptionValueObject._(this.description);

  factory InvoiceDescriptionValueObject.create(String description) {
    if (description.isEmpty) {
      throw ArgumentError('Invalid invoice description');
    }
    return InvoiceDescriptionValueObject._(description);
  }
}
