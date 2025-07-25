class InvoiceAmountValueObject {
  double value;

  InvoiceAmountValueObject._(this.value);

  factory InvoiceAmountValueObject.create(double value) {
    if (value < 0) {
      throw ArgumentError('Valor da nota fiscal não pode ser negativo');
    }
    return InvoiceAmountValueObject._(value);
  }
}
