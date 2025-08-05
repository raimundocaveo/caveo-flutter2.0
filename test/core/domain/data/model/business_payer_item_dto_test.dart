import 'package:flutter_test/flutter_test.dart';
import '../../../../../lib/features/business_payers/data/model/api_business_payer_item_dto.dart';

const documentNumber = '65.775.919/0001-00';

void main() {
  group('BusinessPayerItemDTO', () {
    test('fromJson creates correct instance', () {
      final json = {
        'id': '123',
        'name': 'Test Business',
        'documentNumber': documentNumber,
      };

      final dto = ApiBusinessPayerItemDTO.fromJson(json);

      expect(dto.id, '123');
      expect(dto.name, 'Test Business');
      expect(dto.documentNumber, documentNumber);
    });

    test('toDomain maps DTO to domain entity', () {
      final dto = ApiBusinessPayerItemDTO(
        id: '456',
        name: 'Another Business',
        documentNumber: documentNumber,
      );

      final domain = dto.toDomain();

      expect(domain.id, dto.id);
      expect(domain.name, dto.name);
      expect(domain.documentNumber.formattedValue, dto.documentNumber);
    });
  });
}
