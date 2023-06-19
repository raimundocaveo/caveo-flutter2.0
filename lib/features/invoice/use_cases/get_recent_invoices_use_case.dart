import '../../../api/routes/invoices_routes.dart';
import '../../../models/invoice.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(List<Invoice> invoices);
typedef Failure = void Function(ServerError error);

abstract class GetRecentInvoicesUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetRecentInvoicesUseCase extends GetRecentInvoicesUseCaseProtocol {
  final InvoicesRoutesProtocol routes;

  GetRecentInvoicesUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getRecentInvoices(
      success: (result) {
        try {
          final List<dynamic> rawInvoiceList = result['invoices'];
          final invoiceList = Invoice.fromMaps(rawInvoiceList);
          success?.call(invoiceList);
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
