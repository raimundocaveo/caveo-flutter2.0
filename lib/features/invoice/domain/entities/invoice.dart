import '../value-object/invoice_amout.dart';
import '../value-object/invoice_description.dart';

class InvoiceEntity {
  String id;
  String enterpriseId;
  InvoiceAmountValueObject amount;
  InvoiceDescriptionValueObject description;
  // DateTime? issueDate;
  String status;

  InvoiceEntity._({
    required this.id,
    required this.enterpriseId,
    required this.amount,
    required this.description,
    // required this.issueDate,
    required this.status,
  });

  factory InvoiceEntity.create({
    required String id,
    required String enterpriseId,
    required double amount,
    required String description,
    // required DateTime? issueDate,
    required String status,
  }) {
    return InvoiceEntity._(
      id: id,
      enterpriseId: enterpriseId,
      amount: InvoiceAmountValueObject.create(amount),
      description: InvoiceDescriptionValueObject.create(description),
      // issueDate: issueDate,
      status: status,
    );
  }

  factory InvoiceEntity.empty() {
    return InvoiceEntity._(
      id: '',
      enterpriseId: '',
      amount: InvoiceAmountValueObject.empty(),
      description: InvoiceDescriptionValueObject.empty(),
      // issueDate: null,
      status: '',
    );
  }

  InvoiceEntity copyWith({
    String? id,
    String? enterpriseId,
    InvoiceAmountValueObject? amount,
    InvoiceDescriptionValueObject? description,
    // DateTime? issueDate,
    String? status,
  }) {
    return InvoiceEntity._(
      id: id ?? this.id,
      enterpriseId: enterpriseId ?? this.enterpriseId,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      // issueDate: issueDate ?? this.issueDate,
      status: status ?? this.status,
    );
  }
}
