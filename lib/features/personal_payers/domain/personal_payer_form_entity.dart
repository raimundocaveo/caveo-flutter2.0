import '../../../core/domain/value_object/personal_tax_id_value_object.dart';

class PersonalPayerAddress {
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String neighborhood;
  final int number;

  PersonalPayerAddress({
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.neighborhood,
    required this.number,
  });

  factory PersonalPayerAddress.empty() {
    return PersonalPayerAddress(
      street: '',
      city: '',
      state: '',
      zipCode: '',
      neighborhood: '',
      number: 0,
    );
  }
}

class PersonalPayerFormEntity {
  final String name;
  final PersonalTaxIdValueObject taxId;
  final PersonalPayerAddress address;

  PersonalPayerFormEntity({
    required this.name,
    required this.taxId,
    required this.address,
  });

  factory PersonalPayerFormEntity.empty() {
    return PersonalPayerFormEntity(
      name: '',
      taxId: PersonalTaxIdValueObject.empty(),
      address: PersonalPayerAddress.empty(),
    );
  }

  PersonalPayerFormEntity copyWith({
    String? name,
    PersonalTaxIdValueObject? taxId,
    PersonalPayerAddress? address,
  }) {
    return PersonalPayerFormEntity(
      name: name ?? this.name,
      taxId: taxId ?? this.taxId,
      address: address ?? this.address,
    );
  }
}
