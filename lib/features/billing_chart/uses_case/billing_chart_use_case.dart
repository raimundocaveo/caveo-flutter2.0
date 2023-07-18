import '../../../api/routes/billing_chart_routes.dart';
import '../../../models/graphic.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<BillingChart> graphic);

abstract class BillingChartUseCaseProtocol {
  void execute({required String startDate, required String endDate, Success? success, Failure? failure});
}

class BillingChartUseCase extends BillingChartUseCaseProtocol {
  BillingChartRoutesProtocol routes;

  BillingChartUseCase({required this.routes});

  @override
  void execute({required String startDate, required String endDate, Success? success, Failure? failure}) {
    routes.getInvoicing(
      endDate: endDate,
      startDate: startDate,
      success: (result) {
        try {
          final list = List<BillingChart>.from(result.map((month) => BillingChart.fromMap(month)));

          success?.call(list);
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
