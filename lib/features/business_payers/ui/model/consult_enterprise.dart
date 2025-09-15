import '../../../../core/domain/value_object/enterprise_document_number.dart';

class ConsultEnterpriseActivity {
  final String code;
  final String description;

  ConsultEnterpriseActivity({
    required this.code,
    required this.description,
  });
}

class ConsultEnterpriseAddress {
  final String street;
  final String number;
  final String neighborhood;
  final String state;
  final String zipCode;
  final String city;

  ConsultEnterpriseAddress({
    required this.street,
    required this.number,
    required this.neighborhood,
    required this.state,
    required this.city,
    required this.zipCode,
  });

  String formatAddress() {
    return '$street, $number - $neighborhood, $city/$state, $zipCode';
  }
}

class ConsultEnterprise {
  final String name;
  final ConsultEnterpriseActivity activity;
  final ConsultEnterpriseAddress address;
  final EnterpriseDocumentNumberValueObject documentNumber;

  ConsultEnterprise({
    required this.name,
    required this.activity,
    required this.address,
    required this.documentNumber,
  });
}
