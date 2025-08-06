import '../../../core/domain/value_object/enterprise_document_number.dart';

class BusinessPayerEntity {
  final String id;
  final String name;
  final EnterpriseDocumentNumberValueObject documentNumber;

  BusinessPayerEntity._({
    required this.id,
    required this.name,
    required this.documentNumber,
  });

  factory BusinessPayerEntity.create({
    required String id,
    required String name,
    required String documentNumber,
  }) {
    if (id.isEmpty || name.isEmpty || documentNumber.isEmpty) {
      throw ArgumentError('All fields must be provided');
    }
    final docNumber =
        EnterpriseDocumentNumberValueObject.create(documentNumber);

    return BusinessPayerEntity._(
      id: id,
      name: name,
      documentNumber: docNumber,
    );
  }

  factory BusinessPayerEntity.empty() {
    return BusinessPayerEntity._(
      id: '',
      name: '',
      documentNumber: EnterpriseDocumentNumberValueObject.empty(),
    );
  }
}
