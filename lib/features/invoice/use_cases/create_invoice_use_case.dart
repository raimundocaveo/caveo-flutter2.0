import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/fatura_model.dart';

typedef Success = void Function(Fatura invoice);
typedef Failure = void Function(ServerError error);

abstract class CreateInvoiceUseCaseProtocol {
  void execute({required Fatura invoice, Success? success, Failure? failure});
}

class CreateInvoiceUseCase extends CreateInvoiceUseCaseProtocol {
  final InvoicesRoutesProtocol routes;

  CreateInvoiceUseCase({required this.routes});

  @override
  void execute({required Fatura invoice, Success? success, Failure? failure}) {
    routes.createInvoice(
      invoice: invoice,
      success: (result) {
        try {
          //  final invoiceList = Fatura.fromMaps(rawInvoiceList);
          //  success?.call(invoiceList);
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
