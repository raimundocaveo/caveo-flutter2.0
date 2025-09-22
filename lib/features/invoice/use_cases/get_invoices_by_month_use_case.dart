import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';
import '../models/monthly_invoice.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<MonthlyInvoice> monthlyInvoice);

abstract class GetInvoicesByMonthUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetInvoicesByMonthUseCase extends GetInvoicesByMonthUseCaseProtocol {
  final InvoicesRoutesProtocol routes;

  GetInvoicesByMonthUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getAllInvoiceSeparatedByMonth(
      success: (result) {
        try {
          final invoice =
              List<MonthlyInvoice>.from(result['faturado'].map((invoice) => MonthlyInvoice.fromMap(invoice)));

          success?.call(invoice);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
