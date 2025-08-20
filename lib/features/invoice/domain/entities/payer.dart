import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../business_payers/domain/business_payer_entity.dart';
import '../../../personal_payers/domain/personal_payer_entity.dart';

class PayerEntity {
  final EnterpriseDocumentNumberValueObject documentNumber;
  final String name;
  final String id;
  final String email;

  PayerEntity._({
    required this.documentNumber,
    required this.name,
    required this.id,
    required this.email,
  });

  factory PayerEntity.createPersonaPayer({
    required PersonalPayerEntity personalPayer,
  }) {
    return PayerEntity._(
      documentNumber: personalPayer.documentNumber,
      name: personalPayer.name,
      id: personalPayer.id,
      email: personalPayer.email,
    );
  }

  factory PayerEntity.createBusinessPayer({
    required BusinessPayerEntity businessPayer,
  }) {
    return PayerEntity._(
      documentNumber: businessPayer.documentNumber,
      name: businessPayer.name,
      id: businessPayer.id,
      email: businessPayer.email,
    );
  }

  factory PayerEntity.empty() {
    return PayerEntity._(
      documentNumber: EnterpriseDocumentNumberValueObject.empty(),
      name: '',
      id: '',
      email: '',
    );
  }

  PayerEntity copyWith({
    EnterpriseDocumentNumberValueObject? documentNumber,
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
