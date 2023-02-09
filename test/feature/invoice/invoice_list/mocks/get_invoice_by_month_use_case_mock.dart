import 'package:caveo/features/invoice/models/monthly_invoice.dart';
import 'package:caveo/features/invoice/use_cases/get_invoices_by_month_use_case.dart';
import 'package:caveo/models/server_error.dart';

class GetInvoiceByMonthUseCaseMock implements GetInvoicesByMonthUseCaseProtocol {
  ServerError? error;
  List<MonthlyInvoice>? invoiceList;

  @override
  void execute({Success? success, Failure? failure}) {
    if (error != null) return failure?.call(error!);
    if (invoiceList != null) return success?.call(invoiceList!);
  }
}
