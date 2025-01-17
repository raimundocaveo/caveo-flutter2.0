import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';
import '../../../models/tax.dart';
import '../models/overdue_taxes.dart';

typedef Success = void Function(
  Map<String, dynamic> response,
);

typedef Failure = void Function(ServerError error);

abstract class GetCurrentMonthTaxesByStatusProtocol {
  void execute({Success? success, Failure? failure, TaxStatus? status});
}

class GetCurrentMonthTaxesByStatusUseCase
    extends GetCurrentMonthTaxesByStatusProtocol {
  final BankingRoutesProtocol routes;

  GetCurrentMonthTaxesByStatusUseCase({
    required this.routes,
  });

  @override
  void execute({Success? success, Failure? failure, TaxStatus? status}) {
    routes.getCurrentMonthTaxes(
      status: status,
      success: (result) {
        try {
          final overdueTaxes = (result['data'] as List)
              .map((json) => OverdueTaxes.fromMap(json))
              .toList();

          final total = result['total'];

          final response = {
            'total': total,
            'data': overdueTaxes,
          };

          success?.call(response);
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
