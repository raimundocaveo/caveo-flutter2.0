import 'package:flutter/widgets.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';
import '../../../models/tax.dart';
import '../../taxes/models/overdue_taxes.dart';

typedef Success = void Function(Map<String, dynamic> response);

typedef Failure = void Function(ServerError error);

abstract class GetTaxesByStatusUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    required TaxStatus status,
  });
}

class GetTaxesByStatusUseCase extends GetTaxesByStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetTaxesByStatusUseCase({required this.routes});

  @override
  void execute(
      {Success? success,
      Failure? failure,
      VoidCallback? onComplete,
      required TaxStatus status}) {
    routes.getTaxesByStatus(
      status: status,
      success: (result) {
        final overdueTaxes = (result['data'] as List)
            .map((json) => OverdueTaxes.fromMap(json))
            .toList();

        final total = result['total'];

        final response = {
          'total': total,
          'data': overdueTaxes,
        };

        success?.call(response);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
      onComplete: () {
        onComplete?.call();
      },
    );
  }
}
