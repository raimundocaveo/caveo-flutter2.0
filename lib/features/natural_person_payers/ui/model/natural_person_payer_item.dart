import '../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';

class NaturalPersonPayerItem {
  final String id;
  final String name;
  final NaturalPersonTaxIdValueObject documentNumber;
  final String email;

  NaturalPersonPayerItem({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'documentNumber': documentNumber.value,
      'email': email,
    };
  }
}
