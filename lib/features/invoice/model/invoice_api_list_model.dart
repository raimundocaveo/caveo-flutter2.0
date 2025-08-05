import '../../../core/data/api_pagination_metadata.dart';
import 'invoice_api_model.dart';

class InvoiceApiListModel {
  final List<InvoiceApiModel> invoices;
  final Metadata metadata;

  InvoiceApiListModel({
    required this.invoices,
    required this.metadata,
  });

  factory InvoiceApiListModel.fromJson(Map<String, dynamic>? json) {
    return InvoiceApiListModel(
      invoices: (json?['data'] as List<dynamic>?)
              ?.map((item) =>
                  InvoiceApiModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      metadata: Metadata.fromJson(json?['metaData'] as Map<String, dynamic>?),
    );
  }
}
