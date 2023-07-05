import '../../../models/invoice.dart';

class InvoiceArguments {
  Invoice invoice;
  bool isEditable;

  InvoiceArguments({
    required this.invoice,
    required this.isEditable,
  });
}
