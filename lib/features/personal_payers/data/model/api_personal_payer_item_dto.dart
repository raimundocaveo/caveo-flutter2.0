import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../Personal_payers/ui/model/Personal_payer_item.dart';

class ApiPersonalPayerItemDTO {
  final String id;
  final String name;
  final String documentNumber;
  final String email;

  ApiPersonalPayerItemDTO({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory ApiPersonalPayerItemDTO.fromJson(Map<String, dynamic> json) {
    return ApiPersonalPayerItemDTO(
      id: json['id'].toString(),
      name: json['name'],
      documentNumber: json['cnpj'],
      email: json['email'] ?? '',
    );
  }
}

extension PersonalPayerMapper on ApiPersonalPayerItemDTO {
  PersonalPayerItem toDomain() {
    return PersonalPayerItem(
      id: id,
      name: name,
      documentNumber:
          EnterpriseDocumentNumberValueObject.create(documentNumber),
      email: email,
    );
  }
}
