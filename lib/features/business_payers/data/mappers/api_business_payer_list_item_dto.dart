import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../ui/model/business_payer_item.dart';
import '../model/api_business_payer_item_dto.dart';

extension BusinessPayerListItemDTOExtension on ApiBusinessPayerItemDTO {
  BusinessPayerItem toDomain() {
    return BusinessPayerItem(
      id: id,
      name: name,
      documentNumber:
          EnterpriseDocumentNumberValueObject.create(documentNumber),
      email: email,
    );
  }
}
