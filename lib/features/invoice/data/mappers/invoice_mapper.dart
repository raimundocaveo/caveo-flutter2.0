import '../../model/invoice_api_model.dart';
import '../../ui/model/invoice_list_item.dart';

extension InvoiceApiModelMapper on InvoiceApiModel {
  InvoiceListItem toListItem() {
    return InvoiceListItem.create(
      id: id.toString(),
      enterpriseName: enterprise.name,
      total: total,
      status: status.status,
      expectedDate: expectedDate,
      description: description,
      enterpriseDocumentNumber: enterprise.documentNumber,
      enterpriseId: enterprise.id.toString(),
      enterpriseEmail: enterprise.email,
      payerId: payer.id.toString(),
      payerName: payer.name,
      payerDocumentNumber: payer.documentNumber,
      payerEmail: payer.email,
      pdfFileUrl: pdfFileUrl,
      xmlFileUrl: xmlFileUrl,
    );
  }
}
