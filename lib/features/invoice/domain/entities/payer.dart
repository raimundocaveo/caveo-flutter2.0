import '../../../business_payers/domain/business_payer_entity.dart';
import '../../../natural_person_payers/domain/natural_person_payer_entity.dart';

class PayerEntity {
  final String documentNumber;
  final String name;
  final String id;
  final String email;

  PayerEntity._({
    required this.documentNumber,
    required this.name,
    required this.id,
    required this.email,
  });

  factory PayerEntity.createNaturalPersonPayer({
    required NaturalPersonPayerEntity naturalPerson,
  }) {
    return PayerEntity._(
      documentNumber: naturalPerson.documentNumber.value,
      name: naturalPerson.name,
      id: naturalPerson.id,
      email: naturalPerson.email,
    );
  }

  factory PayerEntity.createBusinessPayer({
    required BusinessPayerEntity businessPayer,
  }) {
    return PayerEntity._(
      documentNumber: businessPayer.documentNumber.document,
      name: businessPayer.name,
      id: businessPayer.id,
      email: businessPayer.email,
    );
  }

  factory PayerEntity.empty() {
    return PayerEntity._(
      documentNumber: '',
      name: '',
      id: '',
      email: '',
    );
  }

  PayerEntity copyWith({
    String? documentNumber,
    String? name,
    String? id,
    String? email,
  }) {
    return PayerEntity._(
      documentNumber: documentNumber ?? this.documentNumber,
      name: name ?? this.name,
      id: id ?? this.id,
      email: email ?? this.email,
    );
  }
}
