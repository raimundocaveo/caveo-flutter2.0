import '../../../api/routes/invoices_routes.dart';
import '../../../models/invoice.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(Invoice invoice);
typedef Failure = void Function(ServerError error);

abstract class CreateInvoiceUseCaseProtocol {
  void execute({required Invoice invoice, Success? success, Failure? failure});
}

class CreateInvoiceUseCase extends CreateInvoiceUseCaseProtocol {
  final InvoicesRoutesProtocol routes;

  CreateInvoiceUseCase({required this.routes});

  @override
  void execute({required Invoice invoice, Success? success, Failure? failure}) {
    routes.createInvoice(
      invoice: invoice,
      success: (result) {
        try {
          final invoice = Invoice.fromMap(result);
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
