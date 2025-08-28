import '../../invoice/ui/model/service_recipient.dart';

class BusinessPayerEntity {
  final String id;
  final String name;
  final ServiceRecipientDocumentNumber documentNumber;
  final String email;

  BusinessPayerEntity._({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory BusinessPayerEntity.create({
    required String id,
    required String name,
    required String documentNumber,
    required String email,
  }) {
    if (id.isEmpty || name.isEmpty || documentNumber.isEmpty) {
      throw ArgumentError('All fields must be provided');
    }
    final docNumber = ServiceRecipientDocumentNumber.create(documentNumber);

    return BusinessPayerEntity._(
      id: id,
      name: name,
      documentNumber: docNumber,
      email: email,
    );
  }

  factory BusinessPayerEntity.empty() {
    return BusinessPayerEntity._(
      id: '',
      name: '',
      documentNumber: ServiceRecipientDocumentNumber.empty(),
      email: '',
    );
  }
}
