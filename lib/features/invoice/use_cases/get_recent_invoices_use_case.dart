import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/fatura_model.dart';

typedef Success = void Function(List<Fatura> invoices);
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
          final invoiceList = Fatura.fromMaps(rawInvoiceList);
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
