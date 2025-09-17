import '../../../core/domain/value_object/natural_person_tax_id_value_object.dart';

class NaturalPersonPayerEntity {
  final String id;
  final String name;
  final NaturalPersonTaxIdValueObject documentNumber;
  final String email;

  NaturalPersonPayerEntity._({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory NaturalPersonPayerEntity.create({
    required String id,
    required String name,
    required String documentNumber,
    required String email,
  }) {
    if (id.isEmpty || name.isEmpty || documentNumber.isEmpty) {
      throw ArgumentError('All fields must be provided');
    }
    final docNumber = NaturalPersonTaxIdValueObject.create(documentNumber);

    return NaturalPersonPayerEntity._(
      id: id,
      name: name,
      documentNumber: docNumber,
      email: email,
    );
  }

  factory NaturalPersonPayerEntity.empty() {
    return NaturalPersonPayerEntity._(
      id: '',
      name: '',
      documentNumber: NaturalPersonTaxIdValueObject.empty(),
      email: '',
    );
  }
}
