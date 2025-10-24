import 'package:result_dart/result_dart.dart';

import '../../../../core/domain/entities/user_profile.dart';
import '../../../../support/extensions/general_extensions.dart';
import '../value-object/invoice_amout.dart';
import '../value-object/invoice_description.dart';
import '../value-object/invoice_issue_date.dart';
import 'payer.dart';
import 'service_city.dart';

class InvoiceEntity {
  String id;
  PayerEntity payer;
  InvoiceAmountValueObject amount;
  InvoiceDescriptionValueObject description;
  InvoiceExpectedDateValueObject expectedDate;
  InvoiceServiceCityEntity serviceCity;
  String status;
  DateTime? previewReceivedAt;

  InvoiceEntity._({
    required this.id,
    required this.payer,
    required this.amount,
    required this.description,
    required this.expectedDate,
    required this.status,
    required this.serviceCity,
    required this.previewReceivedAt,
  });

  factory InvoiceEntity.create({
    required String id,
    required PayerEntity payer,
    required double amount,
    required String description,
    required DateTime expectedDate,
    required String status,
    required InvoiceServiceCityEntity serviceCity,
    required DateTime? previewReceivedAt,
  }) {
    return InvoiceEntity._(
      id: id,
      payer: payer,
      amount: InvoiceAmountValueObject.create(amount),
      description: InvoiceDescriptionValueObject.create(description),
      expectedDate: InvoiceExpectedDateValueObject.create(expectedDate),
      status: status,
      serviceCity: serviceCity,
      previewReceivedAt: previewReceivedAt,
    );
  }

  factory InvoiceEntity.empty(UserProfile userProfile) {
    return InvoiceEntity._(
      id: '',
      payer: PayerEntity.empty(),
      amount: InvoiceAmountValueObject.empty(),
      description: InvoiceDescriptionValueObject.empty(),
      expectedDate: InvoiceExpectedDateValueObject.empty(),
      status: '',
      serviceCity: InvoiceServiceCityEntity(
        city: userProfile.enterprises.first.city ?? '-',
        uf: userProfile.enterprises.first.uf ?? '-',
      ),
      previewReceivedAt: DateTime.now(),
    );
  }

  InvoiceEntity copyWith({
    String? id,
    PayerEntity? payer,
    InvoiceAmountValueObject? amount,
    InvoiceDescriptionValueObject? description,
    InvoiceExpectedDateValueObject? expectedDate,
    String? status,
    InvoiceServiceCityEntity? serviceCity,
    DateTime? previewReceivedAt,
  }) {
    return InvoiceEntity._(
      id: id ?? this.id,
      payer: payer ?? this.payer,
      amount: amount ?? this.amount,
      description: description ?? this.description,
      expectedDate: expectedDate ?? this.expectedDate,
      status: status ?? this.status,
      serviceCity: serviceCity ?? this.serviceCity,
      previewReceivedAt: previewReceivedAt ?? this.previewReceivedAt,
    );
  }

  void updateExpectedDate(DateTime newDate) {
    expectedDate = InvoiceExpectedDateValueObject.create(newDate);

    if (previewReceivedAt != null && newDate.isAfter(previewReceivedAt!)) {
      previewReceivedAt = null;
    }

    // Garante consistência com o calendário
    if (previewReceivedAt == null || previewReceivedAt!.isBefore(newDate)) {
      previewReceivedAt = newDate;
    }
  }

  Result<InvoiceEntity> validate() {
    try {
      if (previewReceivedAt == null) {
        throw ArgumentError('Previsão de recebimento inválida.');
      }
      return Success(
        InvoiceEntity.create(
          id: id,
          payer: payer,
          amount: InvoiceAmountValueObject.create(amount.value).value,
          description:
              InvoiceDescriptionValueObject.create(description.description)
                  .description,
          expectedDate:
              InvoiceExpectedDateValueObject.create(expectedDate.value).value,
          status: status,
          serviceCity: serviceCity,
          previewReceivedAt: previewReceivedAt,
        ),
      );
    } on ArgumentError catch (e) {
      return Failure(ValidationException(e.message));
    } on Exception catch (e) {
      return Failure(ValidationException(e.toString()));
    }
  }
}
