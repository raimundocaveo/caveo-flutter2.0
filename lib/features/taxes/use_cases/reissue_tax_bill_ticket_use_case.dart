import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class ReissueTaxBillTicketUseCaseProtocol {
  void execute({List<int>? taxesIds, Success success, Failure failure});
  void executeAll({required Success success, Failure failure});
}

class ReissueTaxBillTicketUseCase extends ReissueTaxBillTicketUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  ReissueTaxBillTicketUseCase({required this.routes});

  @override
  void execute({List<int>? taxesIds, Success? success, Failure? failure}) {
    routes.reissueTaxBillTicket(
      taxesIds: taxesIds,
      success: (result) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }

  @override
  void executeAll({required Success success, Failure? failure}) {
    routes.reissueAllTaxes(
      success: (result) {
        success();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
