import '../../ui/model/business_payer_item.dart';

class ApiBusinessPayerItemDTO {
  final String id;
  final String name;
  final String documentNumber;

  ApiBusinessPayerItemDTO({
    required this.id,
    required this.name,
    required this.documentNumber,
  });

  factory ApiBusinessPayerItemDTO.fromJson(Map<String, dynamic> json) {
    return ApiBusinessPayerItemDTO(
      id: json['id'].toString(),
      name: json['name'],
      documentNumber: json['cnpj'],
    );
  }
}

extension BusinessPayerMapper on ApiBusinessPayerItemDTO {
  BusinessPayerItem toDomain() {
    return BusinessPayerItem(
      id: id,
      name: name,
      documentNumber: documentNumber,
    );
  }
}
