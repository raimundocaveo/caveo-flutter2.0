import '../../validator/natural_person_payer_form_validator_raw.dart';

class PersonalPayerAddressRaw {
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String neighborhood;
  final String number;
  final String? complement;

  PersonalPayerAddressRaw._({
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.neighborhood,
    required this.number,
    this.complement,
  });

  factory PersonalPayerAddressRaw.create({
    required String street,
    required String city,
    required String state,
    required String zipCode,
    required String neighborhood,
    required String number,
    String? complement,
  }) {
    return PersonalPayerAddressRaw._(
      street: street,
      city: city,
      state: state,
      zipCode: zipCode,
      neighborhood: neighborhood,
      number: number,
      complement: complement,
    );
  }

  factory PersonalPayerAddressRaw.empty() {
    return PersonalPayerAddressRaw._(
      street: '',
      city: '',
      state: '',
      zipCode: '',
      neighborhood: '',
      number: '',
    );
  }

  PersonalPayerAddressRaw copyWith({
    String? street,
    String? city,
    String? state,
    String? zipCode,
    String? neighborhood,
    String? number,
    String? complement,
  }) {
    return PersonalPayerAddressRaw.create(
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

class NaturalPersonPayerFormEntityRaw {
  final String name;
  final String taxId;
  final PersonalPayerAddressRaw address;

  NaturalPersonPayerFormEntityRaw._({
    required this.name,
    required this.taxId,
    required this.address,
  });

  factory NaturalPersonPayerFormEntityRaw.create({
    required String name,
    required String taxId,
    required PersonalPayerAddressRaw address,
  }) {
    try {
      final entity = NaturalPersonPayerFormEntityRaw._(
        name: name,
        taxId: taxId,
        address: address,
      );
      final validator = NaturalPersonPayerFormValidatorRaw().validate(entity);
      if (!validator.isValid) {
        throw ArgumentError(validator.exceptions.first.message);
      }

      return NaturalPersonPayerFormEntityRaw._(
        name: entity.name,
        taxId: entity.taxId,
        address: entity.address,
      );
    } on ArgumentError catch (e) {
      throw ArgumentError('Erro ao criar o formulário: ${e.message}');
    } on Object {
      throw Exception('Erro desconhecido ao criar o formulário');
    }
  }

  NaturalPersonPayerFormEntityRaw copyWith({
    String? name,
    String? taxId,
    PersonalPayerAddressRaw? address,
  }) {
    return NaturalPersonPayerFormEntityRaw._(
      name: name ?? this.name,
      taxId: taxId ?? this.taxId,
      address: address ?? this.address,
    );
  }

  factory NaturalPersonPayerFormEntityRaw.empty() {
    return NaturalPersonPayerFormEntityRaw._(
      name: '',
      taxId: '',
      address: PersonalPayerAddressRaw.empty(),
    );
  }
}
