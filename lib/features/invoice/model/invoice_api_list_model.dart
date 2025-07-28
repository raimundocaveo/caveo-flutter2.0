import 'invoice_api_model.dart';

class InvoiceApiListModel {
  final List<InvoiceApiModel> invoices;

  InvoiceApiListModel({
    required this.invoices,
  });

  factory InvoiceApiListModel.fromJson(List<dynamic>? json) {
    return InvoiceApiListModel(
      invoices:
          json?.map((item) => InvoiceApiModel.fromJson(item)).toList() ?? [],
    );
  }
}
