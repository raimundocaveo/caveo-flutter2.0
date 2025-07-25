import '../value-object/invoice_amout.dart';
import '../value-object/invoice_description.dart';
import '../value-object/invoice_issue_date.dart';

class InvoiceEntity {
  String enterpriseId;
  String serviceInvoiceId;
  String? serviceRenderedId;
  InvoiceAmountValueObject amount;
  InvoiceDescriptionValueObject description;
  InvoiceIssueDateValueObject issueDate;

  InvoiceEntity._({
    required this.enterpriseId,
    required this.serviceInvoiceId,
    this.serviceRenderedId,
    required this.amount,
    required this.description,
    required this.issueDate,
  });

  factory InvoiceEntity.create({
    required String enterpriseId,
    required String serviceInvoiceId,
    required double amount,
    required String description,
    required DateTime issueDate,
    String? serviceRenderedId,
  }) {
    return InvoiceEntity._(
      enterpriseId: enterpriseId,
      serviceInvoiceId: serviceInvoiceId,
      serviceRenderedId: serviceRenderedId,
      amount: InvoiceAmountValueObject.create(amount),
      description: InvoiceDescriptionValueObject.create(description),
      issueDate: InvoiceIssueDateValueObject.create(issueDate),
    );
  }
}
