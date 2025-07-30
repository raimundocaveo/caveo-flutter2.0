import 'invoice_api_model.dart';

class Metadata {
  final int totalData;
  final int totalPages;
  final int currentPage;

  Metadata({
    required this.totalData,
    required this.totalPages,
    required this.currentPage,
  });

  factory Metadata.fromJson(Map<String, dynamic>? json) {
    return Metadata(
      totalData: json?['total'] ?? 0,
      totalPages: json?['last_page'] ?? 1,
      currentPage: json?['current_page'] ?? 1,
    );
  }
}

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
