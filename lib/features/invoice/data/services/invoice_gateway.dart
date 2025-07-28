import 'package:result_dart/result_dart.dart';

class IssueInvoiceGatewayInput {
  final String enterpriseId;

  final double amount;

  IssueInvoiceGatewayInput({
    required this.enterpriseId,
    required this.amount,
  });
}

class IssuedInvoiceOutput {
  final String invoiceId;

  IssuedInvoiceOutput({required this.invoiceId});
}

abstract class InvoiceGateway {
  AsyncResult<IssuedInvoiceOutput> getMostRecentIssueInvoice(
      IssueInvoiceGatewayInput input);
}
