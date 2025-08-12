import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../business_payers/ui/model/business_payer_item.dart';
import '../../../personal_payers/ui/model/Personal_payer_item.dart';
import '../../domain/value-object/invoice_status.dart';

class InvoiceListItem {
  final String id;
  final BusinessPayerItem businessPayer;
  final PersonalPayerItem personalPayer;
  final double total;
  final InvoiceStatusValueObject status;
  final String? expectedDate;
  final String description;

  String formatedExpectedDate() {
    if (expectedDate == null) return 'Data não disponível';
    try {
      final date = DateTime.parse(expectedDate!);
      return date.toFormattedString(DateFormatType.shortDisplay);
    } on Object catch (_) {
      return expectedDate!;
    }
  }

  InvoiceListItem._(
      {required this.id,
      required this.businessPayer,
      required this.total,
      required this.status,
      required this.expectedDate,
      required this.description,
      required this.personalPayer});

  factory InvoiceListItem.create({
    required String id,
    required String enterpriseName,
    required String enterpriseDocumentNumber,
    required String enterpriseEmail,
    required String enterpriseId,
    required double total,
    required String status,
    String? expectedDate,
    required String description,
    required String personalPayerId,
    required String personalPayerName,
    required String personalPayerDocumentNumber,
  }) {
    return InvoiceListItem._(
      id: id,
      businessPayer: BusinessPayerItem(
        id: enterpriseId,
        name: enterpriseName,
        documentNumber: EnterpriseDocumentNumberValueObject.safeCreate(
            enterpriseDocumentNumber),
        email: enterpriseEmail,
      ),
      total: total,
      status: InvoiceStatusValueObject.create(status),
      expectedDate: expectedDate,
      description: description,
      personalPayer: PersonalPayerItem(
        id: personalPayerId,
        name: personalPayerName,
        documentNumber: EnterpriseDocumentNumberValueObject.safeCreate(
          personalPayerDocumentNumber,
        ),
        email: '',
      ),
    );
  }
}
