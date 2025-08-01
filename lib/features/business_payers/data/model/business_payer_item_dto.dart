import '../../domain/business_payer.dart';

class BusinessPayerItemDTO {
  final String id;
  final String name;
  final String documentNumber;

  BusinessPayerItemDTO({
    required this.id,
    required this.name,
    required this.documentNumber,
  });

  factory BusinessPayerItemDTO.fromJson(Map<String, dynamic> json) {
    return BusinessPayerItemDTO(
      id: json['id'],
      name: json['name'],
      documentNumber: json['documentNumber'],
    );
  }
}

extension BusinessPayerMapper on BusinessPayerItemDTO {
  BusinessPayer toDomain() {
    return BusinessPayer.create(
      id: id,
      name: name,
      documentNumber: documentNumber,
    );
  }
}
