import 'package:result_dart/result_dart.dart';

import '../../model/invoice_api_model.dart';

class IssueInvoiceGatewayInput {
  final String enterpriseId;

  final double amount;

  IssueInvoiceGatewayInput({
    required this.enterpriseId,
    required this.amount,
  });
}

abstract class InvoiceGateway {
  AsyncResult<InvoiceApiModel> getMostRecentIssueInvoice(
    IssueInvoiceGatewayInput input,
  );
  AsyncResult<List<InvoiceApiModel>> getInvoices(
    IssueInvoiceGatewayInput input,
  );
}
