class InvoiceAmountValueObject {
  double value;

  InvoiceAmountValueObject._(this.value);

  factory InvoiceAmountValueObject.create(double value) {
    if (value < 0) {
      throw ArgumentError('Invalid invoice amount');
    }
    return InvoiceAmountValueObject._(value);
  }
}
