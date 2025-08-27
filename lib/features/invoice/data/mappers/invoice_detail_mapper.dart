import '../../../../core/domain/entities/user_profile.dart';
import '../../../../core/domain/value_object/enterprise_document_number.dart';
import '../../domain/value-object/invoice_status.dart';
import '../../model/invoice_detail_api_model.dart';
import '../../ui/model/invoice_city.dart';
import '../../ui/model/invoice_detail.dart';
import '../../ui/model/service_provider.dart';
import '../../ui/model/service_recipient.dart';

extension InvoiceDetailApiModelMapper on InvoiceDetailApiModel {
  InvoiceDetail toListItem(UserProfile userProfile) {
    return InvoiceDetail(
      id: id.toString(),
      amount: total ?? 0.0,
      status: InvoiceStatusValueObject.create(status ?? ''),
      expectedDate: DateTime.tryParse(expectedDate ?? ''),
      description: description ?? '-',
      serviceProvider: ServiceProvider(
        name: enterprise.name,
        documentNumber: enterprise.documentNumber,
        email: userProfile.email,
      ),
      serviceRecipient: ServiceRecipient(
        id: payer.id.toString(),
        name: payer.name,
        documentNumber:
            EnterpriseDocumentNumberValueObject.create(payer.documentNumber),
        email: payer.email,
      ),
      cityDetail: InvoiceServiceLocation(
        city: cityInfo.name,
        uf: cityInfo.uf,
      ),
      pdfFileUrl: pdfFile,
      xmlFileUrl: xmlFile,
      ranfsFileUrl: ranfsFile,
    );
  }
}
