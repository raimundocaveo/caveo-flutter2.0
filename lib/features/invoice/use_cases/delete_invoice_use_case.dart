import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class DeleteInvoiceUseCaseProtocol {
  void execute({required String id, Success? success, Failure? failure});
}

class DeleteInvoiceUseCase extends DeleteInvoiceUseCaseProtocol {
  final InvoicesRoutesProtocol routes;

  DeleteInvoiceUseCase({required this.routes});

  @override
  void execute({required String id, Success? success, Failure? failure}) {
    routes.deleteInvoice(
      id: id,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
