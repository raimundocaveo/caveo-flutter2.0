import 'package:result_dart/result_dart.dart';

import '../../../../support/extensions/general_extensions.dart';
import '../value-object/invoice_amout.dart';
import '../value-object/invoice_description.dart';
import '../value-object/invoice_issue_date.dart';
import 'payer.dart';

class InvoiceEntity {
  String id;
  PayerEntity payer;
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
    required PayerEntity payer,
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
      payer: PayerEntity.empty(),
      amount: InvoiceAmountValueObject.empty(),
      description: InvoiceDescriptionValueObject.empty(),
      expectedDate: InvoiceExpectedDateValueObject.empty(),
      status: '',
    );
  }

  InvoiceEntity copyWith({
    String? id,
    PayerEntity? payer,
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

  Result<InvoiceEntity> validate() {
    try {
      return Success(InvoiceEntity.create(
        id: id,
        payer: payer,
        amount: InvoiceAmountValueObject.create(amount.value).value,
        description:
            InvoiceDescriptionValueObject.create(description.description)
                .description,
        expectedDate:
            InvoiceExpectedDateValueObject.create(expectedDate.value).value,
        status: status,
      ));
    } on ArgumentError catch (e) {
      return Failure(ValidationException(e.message));
    } on Exception catch (e) {
      return Failure(ValidationException(e.toString()));
    }
  }
}
