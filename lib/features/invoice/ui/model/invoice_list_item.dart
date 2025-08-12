import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../business_payers/ui/model/business_payer_item.dart';
import '../../domain/value-object/invoice_status.dart';

class InvoiceListItem {
  final String id;
  final BusinessPayerItem businessPayer;
  final double total;
  final InvoiceStatusValueObject status;
  final String? issueAt;
  final String description;

  InvoiceListItem._({
    required this.id,
    required this.businessPayer,
    required this.total,
    required this.status,
    required this.issueAt,
    required this.description,
  });

  factory InvoiceListItem.create({
    required String id,
    required String enterpriseName,
    required String enterpriseDocumentNumber,
    required String enterpriseEmail,
    required String enterpriseId,
    required double total,
    required String status,
    String? issueAt,
    required String description,
  }) {
    return InvoiceListItem._(
      id: id,
      businessPayer: BusinessPayerItem(
        id: enterpriseId,
        name: enterpriseName,
        documentNumber: EnterpriseDocumentNumberValueObject.create(
            enterpriseDocumentNumber),
        email: enterpriseEmail,
      ),
      total: total,
      status: InvoiceStatusValueObject.create(status),
      issueAt: issueAt,
      description: description,
    );
  }
}
