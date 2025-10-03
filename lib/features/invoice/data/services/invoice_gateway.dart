import 'package:result_dart/result_dart.dart';

import '../../model/invoice_api_list_model.dart';
import '../../model/invoice_api_model.dart';

class IssueInvoiceGatewayInput {
  final String documentNumber;

  IssueInvoiceGatewayInput({
    required this.documentNumber,
  });
}

class GetInvoiceListInput {
  final int page;
  final int pageSize;
  final String documentNumber;
  final DateTime date;

  GetInvoiceListInput({
    required this.page,
    this.pageSize = 20,
    required this.documentNumber,
    required this.date,
  });
}

abstract class InvoiceGateway {
  AsyncResult<InvoiceApiModel> getMostRecentIssueInvoice(
    IssueInvoiceGatewayInput input,
  );
  AsyncResult<InvoiceApiListModel> getInvoices(
    GetInvoiceListInput input,
  );
}
