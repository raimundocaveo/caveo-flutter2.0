import 'package:flutter/foundation.dart';

import '../../../api/routes/taxes_routes.dart';
import '../../../models/month_taxes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(MonthTaxes monthTaxes);

abstract class GetTaxesByMonthUseCaseProtocol {
  void execute({@required String year, @required String month, Success success, Failure failure});
}

class GetTaxesByMonthUseCase extends GetTaxesByMonthUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  GetTaxesByMonthUseCase({@required this.routes});

  @override
  void execute({@required String year, @required String month, Success success, Failure failure}) {
    routes.getTaxesByMonth(
      year: year,
      month: month,
      success: (result) {
        try {
          final monthTaxes = MonthTaxes.fromMap(result);

          success?.call(monthTaxes);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.response.data['isSubscriptionActive']);
      },
    );
  }
}
