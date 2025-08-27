import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';

class ServiceProvider {
  final String name;
  final String documentNumber;
  final String email;

  ServiceProvider({
    required this.documentNumber,
    required this.email,
    required this.name,
  });

  static String formatDocumentNumber(String? documentNumber) {
    if (documentNumber == null || documentNumber.isEmpty) {
      return 'N/A';
    }

    final documentNumberCleaned = documentNumber.replaceAll(RegExp(r'\D'), '');
    final isNaturalPerson = documentNumberCleaned.length == 11;
    if (isNaturalPerson) {
      return NaturalPersonTaxIdValueObject.create(documentNumber)
          .formattedValue;
    }

    return EnterpriseDocumentNumberValueObject.create(documentNumberCleaned)
        .formattedValue;
  }
}
