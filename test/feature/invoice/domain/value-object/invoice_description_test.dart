import 'package:caveo/features/invoice/domain/value-object/invoice_description.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InvoiceDescriptionValueObject', () {
    test('should create successfully with valid description', () {
      const description = 'Consulting services';
      final valueObject = InvoiceDescriptionValueObject.create(description);
      expect(valueObject, isA<InvoiceDescriptionValueObject>());
      expect(valueObject.description, equals(description));
    });

    test('should throw ArgumentError when description is empty', () {
      expect(
        () => InvoiceDescriptionValueObject.create('    '),
        throwsA(
          isA<ArgumentError>().having(
            (e) => e.message,
            'message',
            equals('Descrição não pode conter apenas espaços'),
          ),
        ),
      );
    });

    test('should throw ArgumentError when description is invalid', () {
      expect(
        () => InvoiceDescriptionValueObject.create(''),
        throwsA(
          isA<ArgumentError>().having(
            (e) => e.message,
            'message',
            equals('Descrição não pode ser vazia'),
          ),
        ),
      );
    });
  });
}
