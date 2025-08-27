import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../ui/model/consult_enterprise.dart';
import '../model/api_consult_enteprise_data.dart';

extension ConsultEnterpriseMapper on ApiConsultEnterpriseData {
  ConsultEnterprise toDTO() {
    return ConsultEnterprise(
      name: name,
      activity: ConsultEnterpriseActivity(
        code: principalActivities.code,
        description: principalActivities.description,
      ),
      address: ConsultEnterpriseAddress(
        neighborhood: address.neighborhood,
        city: address.city,
        state: address.state,
        zipCode: address.zipCode,
        street: address.street,
        number: address.number,
      ),
      documentNumber: EnterpriseDocumentNumberValueObject.create(
        documentNumber,
      ),
    );
  }
}
