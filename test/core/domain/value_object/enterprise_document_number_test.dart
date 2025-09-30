import 'package:caveo/core/domain/value_object/enterprise_document_number.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('enterprise_document_number', () {
    test('Should create a valid EnterpriseDocumentNumber', () {
      final docNumber =
          EnterpriseDocumentNumberValueObject.create('20.598.305/0001-54');
      expect(docNumber.formattedValue, '20.598.305/0001-54');
      expect(docNumber.unformattedValue, '20598305000154');
      expect(docNumber.isValid(), isTrue);
    });

    test(
        'Should create a valid EnterpriseDocumentNumber with unformatted value',
        () {
      final docNumber =
          EnterpriseDocumentNumberValueObject.create('20598305000154');

      expect(docNumber.formattedValue, '20.598.305/0001-54');
      expect(docNumber.unformattedValue, '20598305000154');
      expect(docNumber.isValid(), isTrue);
    });

    test('Should not create an invalid EnterpriseDocumentNumber', () {
      expect(
        () => EnterpriseDocumentNumberValueObject.create('20.598.305/0001'),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
