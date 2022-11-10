import '../../../api/routes/billing_chart_routes.dart';
import '../../../models/server_error.dart';
import '../models/billing_details.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<BillingDetails> listTotalBilling, List<BillingDetails> listDutyBilling);

abstract class BarCharttUseCaseProtocol {
  void execute({required String starDate, required String endDate, Success? success, Failure? failure});
}

class BarChartUseCase extends BarCharttUseCaseProtocol {
  BillingChartRoutesProtocol routes;

  BarChartUseCase({required this.routes});

  @override
  void execute({required String starDate, required String endDate, Success? success, Failure? failure}) {
    routes.getDuty(
      starDate: starDate,
      endDate: endDate,
      success: (result) {
        try {
          final listTotalBilling = List<BillingDetails>.from(result[0].map((month) => BillingDetails.fromMap(month)));
          final listDutyBilling = List<BillingDetails>.from(result[1].map((month) => BillingDetails.fromMap(month)));

          // print('Fatura total${result[0]}');
          // print('Plantao Mensal${result[1]}');

          success?.call(listTotalBilling, listDutyBilling);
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
