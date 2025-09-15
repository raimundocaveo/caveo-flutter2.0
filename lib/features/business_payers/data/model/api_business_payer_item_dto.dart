import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../ui/model/business_payer_item.dart';

class ApiBusinessPayerItemDTO {
  final String id;
  final String name;
  final String documentNumber;
  final String email;

  ApiBusinessPayerItemDTO({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory ApiBusinessPayerItemDTO.fromJson(Map<String, dynamic> json) {
    return ApiBusinessPayerItemDTO(
      id: json['id'].toString(),
      name: json['name'],
      documentNumber: json['cnpj'],
      email: json['email'] ?? '',
    );
  }
}

extension BusinessPayerMapper on ApiBusinessPayerItemDTO {
  BusinessPayerItem toDomain() {
    return BusinessPayerItem(
      id: id,
      name: name,
      documentNumber:
          EnterpriseDocumentNumberValueObject.create(documentNumber),
      email: email,
    );
  }
}
