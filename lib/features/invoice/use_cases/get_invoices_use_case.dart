import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class GetInvoicesUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    required String starDate,
    required String endDate,
  });
}

class GetInvoicesUseCase extends GetInvoicesUseCaseProtocol {
  final InvoicesRoutesProtocol routes;
  GetInvoicesUseCase({required this.routes});

  @override
  void execute({
    Success? success,
    Failure? failure,
    required String starDate,
    required String endDate,
  }) {
    routes.getInvoices(
      starDate: starDate,
      endDate: endDate,
      success: (result) {},
      failure: (error) {},
    );
  }
}
