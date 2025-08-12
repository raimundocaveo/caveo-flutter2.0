import '../../../business_payers/domain/business_payer_entity.dart';
import '../value-object/invoice_amout.dart';
import '../value-object/invoice_description.dart';
import '../value-object/invoice_issue_date.dart';

class InvoiceEntity {
  String id;
  BusinessPayerEntity payer;
  InvoiceAmountValueObject amount;
  InvoiceDescriptionValueObject description;
  InvoiceExpectedDateValueObject expectedDate;
  String status;

  InvoiceEntity._({
    required this.id,
    required this.payer,
    required this.amount,
    required this.description,
    required this.expectedDate,
    required this.status,
  });

  factory InvoiceEntity.create({
    required String id,
    required BusinessPayerEntity payer,
    required double amount,
    required String description,
    required DateTime expectedDate,
    required String status,
  }) {
    return InvoiceEntity._(
      id: id,
      payer: payer,
      amount: InvoiceAmountValueObject.create(amount),
      description: InvoiceDescriptionValueObject.create(description),
      expectedDate: InvoiceExpectedDateValueObject.create(expectedDate),
      status: status,
    );
  }

  factory InvoiceEntity.empty() {
    return InvoiceEntity._(
      id: '',
      payer: BusinessPayerEntity.empty(),
      amount: InvoiceAmountValueObject.empty(),
      description: InvoiceDescriptionValueObject.empty(),
      expectedDate: InvoiceExpectedDateValueObject.empty(),
      status: '',
    );
  }

  InvoiceEntity copyWith({
    String? id,
    BusinessPayerEntity? payer,
    InvoiceAmountValueObject? amount,
    InvoiceDescriptionValueObject? description,
    InvoiceExpectedDateValueObject? expectedDate,
    String? status,
  }) {
    return InvoiceEntity._(
      id: id ?? this.id,
      payer: payer ?? this.payer,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      expectedDate: expectedDate ?? this.expectedDate,
      status: status ?? this.status,
    );
  }
}
