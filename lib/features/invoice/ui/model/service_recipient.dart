import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';

enum ServiceRecipientDocumentType { cpf, cnpj, invalid }

class ServiceRecipientDocumentNumber {
  final String document;

  ServiceRecipientDocumentNumber._({
    required this.document,
  });

  String get cleaned => document.replaceAll(RegExp(r'\D'), '');

  factory ServiceRecipientDocumentNumber.empty() {
    return ServiceRecipientDocumentNumber._(document: '');
  }

  factory ServiceRecipientDocumentNumber.create(String document) {
    final cleanedDocument = document.replaceAll(RegExp(r'\D'), '');

    if (cleanedDocument.length == 11 || cleanedDocument.length == 14) {
      return ServiceRecipientDocumentNumber._(document: cleanedDocument);
    } else {
      throw Exception('Número de documento inválido');
    }
  }

  factory ServiceRecipientDocumentNumber.safeCreate(String document) {
    try {
      return ServiceRecipientDocumentNumber.create(document);
    } on Object catch (_) {
      return ServiceRecipientDocumentNumber._(document: 'N/A');
    }
  }

  ServiceRecipientDocumentType get type {
    if (cleaned.length == 11) {
      return ServiceRecipientDocumentType.cpf;
    } else if (cleaned.length == 14) {
      return ServiceRecipientDocumentType.cnpj;
    } else {
      return ServiceRecipientDocumentType.invalid;
    }
  }

  String get labelDocument {
    switch (type) {
      case ServiceRecipientDocumentType.cpf:
        return 'CPF';
      case ServiceRecipientDocumentType.cnpj:
        return 'CNPJ';
      case ServiceRecipientDocumentType.invalid:
        return 'Documento inválido';
    }
  }

  String get tryFormat {
    final cleanedDoc = cleaned;

    try {
      if (type == ServiceRecipientDocumentType.cpf) {
        return NaturalPersonTaxIdValueObject.create(cleanedDoc).formattedValue;
      }
      if (type == ServiceRecipientDocumentType.cnpj) {
        return EnterpriseDocumentNumberValueObject.create(cleanedDoc)
            .formattedValue;
      }

      return document;
    } on Object catch (_) {
      return document;
    }
  }
}

class ServiceRecipient {
  final String id;
  final String name;
  final ServiceRecipientDocumentNumber documentNumber;
  final String email;

  ServiceRecipient({
    required this.id,
    required this.documentNumber,
    required this.email,
    required this.name,
  });
}
