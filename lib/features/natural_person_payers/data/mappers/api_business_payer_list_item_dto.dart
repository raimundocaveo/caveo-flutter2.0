import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../../business_payers/data/model/api_business_payer_item_dto.dart';
import '../../../business_payers/ui/model/business_payer_item.dart';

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
