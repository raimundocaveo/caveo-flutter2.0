import '../../../../core/domain/value_object/natural_person_tax_id_value_object.dart';
import '../../ui/model/natural_person_payer_item.dart';
import '../model/api_natural_person_payer_item_dto.dart';

extension NaturalPersonPayerListItemDTOExtension
    on ApiNaturalPersonPayerItemDTO {
  NaturalPersonPayerItem toDomain() {
    return NaturalPersonPayerItem(
      id: id,
      name: name,
      documentNumber: NaturalPersonTaxIdValueObject.create(
        documentNumber,
      ),
      email: email,
    );
  }
}
