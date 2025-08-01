import '../../../core/domain/value_object/enterprise_document_number.dart';

class BusinessPayer {
  final String id;
  final String name;
  final EnterpriseDocumentNumberValueObject documentNumber;

  BusinessPayer._({
    required this.id,
    required this.name,
    required this.documentNumber,
  });

  factory BusinessPayer.create({
    required String id,
    required String name,
    required String documentNumber,
  }) {
    final docNumber =
        EnterpriseDocumentNumberValueObject.create(documentNumber);
    return BusinessPayer._(
      id: id,
      name: name,
      documentNumber: docNumber,
    );
  }
}
