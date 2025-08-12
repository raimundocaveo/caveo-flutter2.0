import '../../domain/value-object/invoice_status.dart';

class InvoiceListItem {
  final String id;
  final String enterpriseName;
  final double total;
  final InvoiceStatusValueObject status;
  final String? issueAt;
  final String description;

  InvoiceListItem._({
    required this.id,
    required this.enterpriseName,
    required this.total,
    required this.status,
    required this.issueAt,
    required this.description,
  });

  factory InvoiceListItem.create({
    required String id,
    required String enterpriseName,
    required double total,
    required String status,
    String? issueAt,
    required String description,
  }) {
    return InvoiceListItem._(
      id: id,
      enterpriseName: enterpriseName,
      total: total,
      status: InvoiceStatusValueObject.create(status),
      issueAt: issueAt,
      description: description,
    );
  }
}
