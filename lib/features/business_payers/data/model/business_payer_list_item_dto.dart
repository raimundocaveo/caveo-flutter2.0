import '../../domain/business_payer_list.dart';
import 'business_payer_item_dto.dart';

class BusinessPayerListItemDTO {
  final List<BusinessPayerItemDTO> payers;

  BusinessPayerListItemDTO({required this.payers});

  factory BusinessPayerListItemDTO.fromJson(List<dynamic> json) {
    final payers =
        json.map((item) => BusinessPayerItemDTO.fromJson(item)).toList();
    return BusinessPayerListItemDTO(payers: payers);
  }
}

extension BusinessPayerListItemDTOExtension on BusinessPayerListItemDTO {
  BusinessPayerList toDomain() {
    return BusinessPayerList(
      payers: payers.map((payer) => payer.toDomain()).toList(),
    );
  }
}
