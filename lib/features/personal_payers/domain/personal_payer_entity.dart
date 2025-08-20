import '../../../core/domain/value_object/enterprise_document_number.dart';

class PersonalPayerEntity {
  final String id;
  final String name;
  final EnterpriseDocumentNumberValueObject documentNumber;
  final String email;

  PersonalPayerEntity._({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory PersonalPayerEntity.create({
    required String id,
    required String name,
    required String documentNumber,
    required String email,
  }) {
    if (id.isEmpty || name.isEmpty || documentNumber.isEmpty) {
      throw ArgumentError('All fields must be provided');
    }
    final docNumber =
        EnterpriseDocumentNumberValueObject.create(documentNumber);

    return PersonalPayerEntity._(
      id: id,
      name: name,
      documentNumber: docNumber,
      email: email,
    );
  }

  factory PersonalPayerEntity.empty() {
    return PersonalPayerEntity._(
      id: '',
      name: '',
      documentNumber: EnterpriseDocumentNumberValueObject.empty(),
      email: '',
    );
  }
}
