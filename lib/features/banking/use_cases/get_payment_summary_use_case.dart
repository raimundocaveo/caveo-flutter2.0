import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(Map<String, dynamic> response);

typedef Failure = void Function(ServerError error);

abstract class GetPaymentSummaryUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetPaymentSummaryUseCase extends GetPaymentSummaryUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPaymentSummaryUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getPaymentSummary(
      success: (result) {
        success?.call(result);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
