import '../../../../core/domain/value_object/enterprise_document_number.dart';

import '../../ui/model/Personal_payer_item.dart';
import '../model/api_personal_payer_item_dto.dart';

extension PersonalPayerListItemDTOExtension on ApiPersonalPayerItemDTO {
  PersonalPayerItem toDomain() {
    return PersonalPayerItem(
      id: id,
      name: name,
      documentNumber:
          EnterpriseDocumentNumberValueObject.create(documentNumber),
      email: email,
    );
  }
}
