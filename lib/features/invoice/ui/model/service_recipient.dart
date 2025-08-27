import '../../../../core/domain/value_object/enterprise_document_number.dart';

class ServiceRecipient {
  final String id;
  final String name;
  final EnterpriseDocumentNumberValueObject documentNumber;
  final String email;

  ServiceRecipient({
    required this.id,
    required this.documentNumber,
    required this.email,
    required this.name,
  });
}
