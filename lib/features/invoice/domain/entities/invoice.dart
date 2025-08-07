import '../../../business_payers/domain/business_payer_entity.dart';
import '../value-object/invoice_amout.dart';
import '../value-object/invoice_description.dart';
import '../value-object/invoice_issue_date.dart';

class InvoiceEntity {
  String id;
  BusinessPayerEntity payer;
  InvoiceAmountValueObject amount;
  InvoiceDescriptionValueObject description;
  InvoiceIssueDateValueObject issueDate;
  String status;

  InvoiceEntity._({
    required this.id,
    required this.payer,
    required this.amount,
    required this.description,
    required this.issueDate,
    required this.status,
  });

  factory InvoiceEntity.create({
    required String id,
    required BusinessPayerEntity payer,
    required double amount,
    required String description,
    required DateTime issueDate,
    required String status,
  }) {
    return InvoiceEntity._(
      id: id,
      payer: payer,
      amount: InvoiceAmountValueObject.create(amount),
      description: InvoiceDescriptionValueObject.create(description),
      issueDate: InvoiceIssueDateValueObject.create(issueDate),
      status: status,
    );
  }

  factory InvoiceEntity.empty() {
    return InvoiceEntity._(
      id: '',
      payer: BusinessPayerEntity.empty(),
      amount: InvoiceAmountValueObject.empty(),
      description: InvoiceDescriptionValueObject.empty(),
      issueDate: InvoiceIssueDateValueObject.empty(),
      status: '',
    );
  }

  InvoiceEntity copyWith({
    String? id,
    BusinessPayerEntity? payer,
    InvoiceAmountValueObject? amount,
    InvoiceDescriptionValueObject? description,
    InvoiceIssueDateValueObject? issueDate,
    String? status,
  }) {
    return InvoiceEntity._(
      id: id ?? this.id,
      payer: payer ?? this.payer,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      issueDate: issueDate ?? this.issueDate,
      status: status ?? this.status,
    );
  }
}
