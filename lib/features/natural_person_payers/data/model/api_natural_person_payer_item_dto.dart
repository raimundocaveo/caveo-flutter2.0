import '../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';
import '../../ui/model/natural_person_payer_item.dart';

class ApiNaturalPersonPayerItemDTO {
  final String id;
  final String name;
  final String documentNumber;
  final String email;

  ApiNaturalPersonPayerItemDTO({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory ApiNaturalPersonPayerItemDTO.fromJson(Map<String, dynamic> json) {
    return ApiNaturalPersonPayerItemDTO(
      id: json['id'].toString(),
      name: json['name'],
      documentNumber: json['cpf'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

extension PersonalPayerMapper on ApiNaturalPersonPayerItemDTO {
  NaturalPersonPayerItem toDomain() {
    return NaturalPersonPayerItem(
      id: id,
      name: name,
      documentNumber: NaturalPersonTaxIdValueObject.create(documentNumber),
      email: email,
    );
  }
}
