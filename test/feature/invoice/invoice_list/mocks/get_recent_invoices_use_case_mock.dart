import 'package:caveo/features/invoice/use_cases/get_recent_invoices_use_case.dart';
import 'package:caveo/models/invoice.dart';
import 'package:caveo/models/server_error.dart';

class GetRecentInvoicesUseCaseMock implements GetRecentInvoicesUseCaseProtocol {
  ServerError? error;
  List<Invoice>? invoiceList;

  @override
  void execute({Success? success, Failure? failure}) {
    if (error != null) return failure?.call(error!);
    if (invoiceList != null) return success?.call(invoiceList!);
  }
}
