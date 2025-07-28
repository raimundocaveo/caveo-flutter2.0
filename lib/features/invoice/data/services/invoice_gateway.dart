import 'package:result_dart/result_dart.dart';

import '../../model/invoice_api_list_model.dart';
import '../../model/invoice_api_model.dart';

class IssueInvoiceGatewayInput {
  final String enterpriseId;

  IssueInvoiceGatewayInput({
    required this.enterpriseId,
  });
}

class GetInvoiceListInput {
  final int page;
  final int pageSize;

  GetInvoiceListInput({
    required this.page,
    required this.pageSize,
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
