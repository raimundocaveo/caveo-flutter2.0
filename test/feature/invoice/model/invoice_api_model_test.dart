import 'package:caveo/features/invoice/model/invoice_api_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InvoiceApiModel', () {
    test('should parse JSON correctly', () {
      final json = {
        'id': '123',
        'description': 'Test Invoice',
        'status': 'pending',
        'issueAt': '2023-10-01T00:00:00Z',
        'total': 100.0,
        'enterprise': {
          'id': 'ent123',
          'name': 'Test Enterprise',
          'documentNumber': '123456789',
        },
      };

      final invoice = InvoiceApiModel.fromJson(json);

      expect(invoice.id, '123');
      expect(invoice.total, 100.0);
      expect(invoice.description, 'Test Invoice');
      expect(invoice.status, isA<InvoiceStatusApiModel>());
      expect(invoice.issueAt, DateTime.parse('2023-10-01T00:00:00Z'));
    });

    test('should throw exception for unknown status', () {
      final json = {
        'id': '123',
        'description': 'Test Invoice',
        'status': 'unknown',
        'issueAt': '2023-10-01T00:00:00Z',
        'total': 100.0,
        'enterprise': {
          'id': 'ent123',
          'name': 'Test Enterprise',
          'documentNumber': '123456789',
        },
      };
      expect(
        () => InvoiceApiModel.fromJson(json),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('Nota fiscal com status desconhecido'),
        )),
      );
    });
  });
}
