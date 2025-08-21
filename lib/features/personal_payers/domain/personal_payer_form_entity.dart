import '../../../core/domain/value_object/personal_tax_id_value_object.dart';
import '../validator/personal_payer_form_validator.dart';

class PersonalPayerAddress {
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String neighborhood;
  final int number;
  final String? complement;

  PersonalPayerAddress._({
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.neighborhood,
    required this.number,
    this.complement,
  });

  factory PersonalPayerAddress.create({
    required String street,
    required String city,
    required String state,
    required String zipCode,
    required String neighborhood,
    required int number,
    String? complement,
  }) {
    return PersonalPayerAddress._(
      street: street,
      city: city,
      state: state,
      zipCode: zipCode,
      neighborhood: neighborhood,
      number: number,
      complement: complement,
    );
  }

  factory PersonalPayerAddress.empty() {
    return PersonalPayerAddress._(
      street: '',
      city: '',
      state: '',
      zipCode: '',
      neighborhood: '',
      number: 0,
    );
  }

  PersonalPayerAddress copyWith({
    String? street,
    String? city,
    String? state,
    String? zipCode,
    String? neighborhood,
    int? number,
    String? complement,
  }) {
    return PersonalPayerAddress.create(
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      neighborhood: neighborhood ?? this.neighborhood,
      number: number ?? this.number,
      complement: complement ?? this.complement,
    );
  }
}

class PersonalPayerFormEntity {
  final String name;
  final PersonalTaxIdValueObject taxId;
  final PersonalPayerAddress address;

  String formattedAddress() {
    return '${address.street}, ${address.number}, ${address.neighborhood}, ${address.city} - ${address.state}, ${address.zipCode}';
  }

  PersonalPayerFormEntity._({
    required this.name,
    required this.taxId,
    required this.address,
  });

  factory PersonalPayerFormEntity.empty() {
    return PersonalPayerFormEntity._(
      name: '',
      taxId: PersonalTaxIdValueObject.empty(),
      address: PersonalPayerAddress.empty(),
    );
  }

  factory PersonalPayerFormEntity.create({
    required String name,
    required String taxId,
    required PersonalPayerAddress address,
  }) {
    try {
      final entity = PersonalPayerFormEntity._(
        name: name,
        taxId: PersonalTaxIdValueObject.create(taxId),
        address: address,
      );
      final validator = PersonalPayerFormValidator().validate(entity);
      if (!validator.isValid) {
        throw ArgumentError(validator.exceptions.first.message);
      }

      return PersonalPayerFormEntity._(
        name: entity.name,
        taxId: entity.taxId,
        address: entity.address,
      );
    } on ArgumentError catch (e) {
      throw ArgumentError(e.message);
    } on Object {
      throw ArgumentError('Erro ao confirmar os dados');
    }
  }
}
