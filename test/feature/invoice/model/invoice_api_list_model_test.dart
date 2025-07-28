import 'package:caveo/features/invoice/model/invoice_api_list_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('InvoiceApiListModel', () {
    test('should parse JSON correctly', () {
      final json = [
        {
          'id': '123',
          'description': 'Test Invoice 1',
          'status': 'pending',
          'issueAt': '2023-10-01T00:00:00Z',
          'total': 100.0,
          'enterprise': {
            'id': 'ent123',
            'name': 'Test Enterprise',
            'documentNumber': '123456789',
          },
        },
        {
          'id': '456',
          'description': 'Test Invoice 2',
          'status': 'paid',
          'issueAt': '2023-10-02T00:00:00Z',
          'total': 200.0,
          'enterprise': {
            'id': 'ent456',
            'name': 'Another Enterprise',
            'documentNumber': '987654321',
          },
        },
      ];

      final invoiceList = InvoiceApiListModel.fromJson(json);

      expect(invoiceList.invoices.length, 2);
      expect(invoiceList.invoices[0].id, '123');
      expect(invoiceList.invoices[1].id, '456');
    });

    test('should handle empty JSON list', () {
      final json = [];

      final invoiceList = InvoiceApiListModel.fromJson(json);

      expect(invoiceList.invoices, isEmpty);
    });

    test('should handle null JSON list', () {
      const json = null;

      final invoiceList = InvoiceApiListModel.fromJson(json);

      expect(invoiceList.invoices, isEmpty);
    });

    test('Should throw exception for invalid JSON', () {
      final json = [
        {
          'id': '123',
          'description': 'Test Invoice',
          // Missing status, issueAt, and total
        },
      ];

      expect(
        () => InvoiceApiListModel.fromJson(json),
        throwsA(isA<TypeError>()),
      );
    });
  });
}
