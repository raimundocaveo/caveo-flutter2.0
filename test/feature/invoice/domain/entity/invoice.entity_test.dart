import 'package:caveo/features/invoice/domain/entities/invoice.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {}
// void main() {

//   group('invoice.entity', () {
//     test('Should create a valid invoice entity', () {
//       final invoice = InvoiceEntity.create(
//         id: 'invoice123',
//         status: 'pending',
//         enterpriseId: 'client123',
//         amount: 150.0,
//         description: 'Consulting services',
//         issueDate: DateTime.now().toString(),
//       );

//       expect(invoice, isA<InvoiceEntity>());
//     });

//     test('Should throw error for invoice.entity with negative amount', () {
//       expect(
//         () => InvoiceEntity.create(
//           enterpriseId: 'client123',
//           id: 'invoice123',
//           status: 'pending',
//           amount: -150.0,
//           description: 'Consulting services',
//           issueDate: DateTime.now().toString(),
//         ),
//         throwsA(isA<ArgumentError>()),
//       );
//     });

//     test('Should throw error for invoice.entity with empty description', () {
//       expect(
//         () => InvoiceEntity.create(
//           id: 'invoice123',
//           status: 'pending',
//           enterpriseId: 'client123',
//           amount: 150.0,
//           description: '',
//           issueDate: DateTime.now(),
//         ),
//         throwsA(isA<ArgumentError>()),
//       );
//     });

//     test('Should throw error for invoice.entity with past issue date', () {
//       expect(
//         () => InvoiceEntity.create(
//           id: 'invoice123',
//           status: 'pending',
//           enterpriseId: 'client123',
//           amount: 150.0,
//           description: 'Consulting services',
//           issueDate:
//               DateTime.now().subtract(const Duration(days: 1)).toString(),
//         ),
//         throwsA(isA<ArgumentError>()),
//       );
//     });
//   });
// }
