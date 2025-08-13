import 'package:result_dart/result_dart.dart';

import '../../model/invoice_api_list_model.dart';
import '../../model/invoice_api_model.dart';

class IssueInvoiceGatewayInput {
  final String enterpriseId;

  IssueInvoiceGatewayInput({
    required this.enterpriseId,
  });

  @override
  int get hashCode => enterpriseId.hashCode;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is IssueInvoiceGatewayInput &&
        other.enterpriseId == enterpriseId;
  }
}

class GetInvoiceListInput {
  final int page;
  final int pageSize;
  final String documentNumber;

  GetInvoiceListInput({
    required this.page,
    this.pageSize = 20,
    required this.documentNumber,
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
