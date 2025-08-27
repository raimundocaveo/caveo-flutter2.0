import '../../../core/domain/value_object/natural_person_tax_id_value_object.dart';
import '../validator/natural_person_payer_form_validator.dart';

class NaturalPersonPayerAddress {
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String neighborhood;
  final String number;
  final String? complement;

  NaturalPersonPayerAddress._({
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.neighborhood,
    required this.number,
    this.complement,
  });

  factory NaturalPersonPayerAddress.create({
    required String street,
    required String city,
    required String state,
    required String zipCode,
    required String neighborhood,
    required String number,
    String? complement,
  }) {
    return NaturalPersonPayerAddress._(
      street: street,
      city: city,
      state: state,
      zipCode: zipCode,
      neighborhood: neighborhood,
      number: number,
      complement: complement,
    );
  }

  factory NaturalPersonPayerAddress.empty() {
    return NaturalPersonPayerAddress._(
      street: '',
      city: '',
      state: '',
      zipCode: '',
      neighborhood: '',
      number: '',
    );
  }

  NaturalPersonPayerAddress copyWith({
    String? street,
    String? city,
    String? state,
    String? zipCode,
    String? neighborhood,
    String? number,
    String? complement,
  }) {
    return NaturalPersonPayerAddress.create(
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

class NaturalPersonPayerFormEntity {
  final String name;
  final NaturalPersonTaxIdValueObject taxId;
  final NaturalPersonPayerAddress address;

  String formattedAddress() {
    return '${address.street}, ${address.number}, ${address.neighborhood}, ${address.city} - ${address.state}, ${address.zipCode}';
  }

  NaturalPersonPayerFormEntity._({
    required this.name,
    required this.taxId,
    required this.address,
  });

  factory NaturalPersonPayerFormEntity.empty() {
    return NaturalPersonPayerFormEntity._(
      name: '',
      taxId: NaturalPersonTaxIdValueObject.empty(),
      address: NaturalPersonPayerAddress.empty(),
    );
  }

  factory NaturalPersonPayerFormEntity.create({
    required String name,
    required String taxId,
    required NaturalPersonPayerAddress address,
  }) {
    try {
      final entity = NaturalPersonPayerFormEntity._(
        name: name,
        taxId: NaturalPersonTaxIdValueObject.create(taxId),
        address: address,
      );
      final validator = NaturalPersonPayerFormValidator().validate(entity);
      if (!validator.isValid) {
        throw ArgumentError(validator.exceptions.first.message);
      }

      return NaturalPersonPayerFormEntity._(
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
