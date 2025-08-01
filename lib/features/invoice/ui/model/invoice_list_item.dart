class InvoiceListItem {
  final String id;
  final String enterpriseName;
  final double total;
  final String status;
  final String? issueAt;

  InvoiceListItem({
    required this.id,
    required this.enterpriseName,
    required this.total,
    required this.status,
    required this.issueAt,
  });
}
