import '../value-object/invoice_amout.dart';
import '../value-object/invoice_description.dart';
import '../value-object/invoice_issue_date.dart';

class InvoiceEntity {
  String id;
  String enterpriseId;
  InvoiceAmountValueObject amount;
  InvoiceDescriptionValueObject description;
  InvoiceIssueDateValueObject issueDate;
  String status;

  InvoiceEntity._({
    required this.id,
    required this.enterpriseId,
    required this.amount,
    required this.description,
    required this.issueDate,
    required this.status,
  });

  factory InvoiceEntity.create({
    required String id,
    required String enterpriseId,
    required double amount,
    required String description,
    required DateTime issueDate,
    required String status,
  }) {
    return InvoiceEntity._(
      id: id,
      enterpriseId: enterpriseId,
      amount: InvoiceAmountValueObject.create(amount),
      description: InvoiceDescriptionValueObject.create(description),
      issueDate: InvoiceIssueDateValueObject.create(issueDate),
      status: status,
    );
  }
}
