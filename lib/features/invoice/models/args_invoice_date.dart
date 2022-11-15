import '../../../shared/models/fatura_model.dart';

class ArgumentsInvoiceDate {
  Fatura invoice;
  bool isEditable;

  ArgumentsInvoiceDate({
    required this.invoice,
    required this.isEditable,
  });
}
