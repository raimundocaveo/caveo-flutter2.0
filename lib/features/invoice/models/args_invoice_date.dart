import '../../../shared/models/fatura_model.dart';

class ArgsInvoiceDate {
  Fatura invoice;
  bool isEditable;

  ArgsInvoiceDate({
    required this.invoice,
    required this.isEditable,
  });
}
