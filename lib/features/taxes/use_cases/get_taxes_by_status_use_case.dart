import '../../../api/routes/payment_routes.dart';
import '../../../models/server_error.dart';
import '../../../models/tax.dart';
import '../models/overdue_taxes.dart';

typedef Success = void Function(
  Map<String, dynamic> response,
);

typedef Failure = void Function(ServerError error);

abstract class GetTaxesByStatusUseCaseProtocol {
  void execute({Success? success, Failure? failure, TaxStatus? status});
}

class GetTaxesByStatusUseCase extends GetTaxesByStatusUseCaseProtocol {
  final PaymentRoutesProtocol routes;

  GetTaxesByStatusUseCase({
    required this.routes,
  });

  @override
  void execute({Success? success, Failure? failure, TaxStatus? status}) {
    routes.getTaxesByStatus(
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
