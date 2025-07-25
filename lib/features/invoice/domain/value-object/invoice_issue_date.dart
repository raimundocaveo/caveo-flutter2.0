class InvoiceIssueDateValueObject {
  DateTime issueDate;

  InvoiceIssueDateValueObject._(this.issueDate);

  factory InvoiceIssueDateValueObject.create(DateTime date) {
    if (date.isBefore(DateTime.now().subtract(Duration(
      hours: DateTime.now().hour,
      minutes: DateTime.now().minute,
      seconds: DateTime.now().second,
      milliseconds: DateTime.now().millisecond,
      microseconds: DateTime.now().microsecond,
    )))) {
      throw ArgumentError('Invalid invoice issue date');
    }
    return InvoiceIssueDateValueObject._(date);
  }
}
