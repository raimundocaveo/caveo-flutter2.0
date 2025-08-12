import '../../../../core/domain/value_object/enterprise_document_number.dart';

class BusinessPayerItem {
  final String id;
  final String name;
  final EnterpriseDocumentNumberValueObject documentNumber;
  final String email;

  BusinessPayerItem({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });
}
