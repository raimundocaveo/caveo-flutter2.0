import 'package:flutter/foundation.dart';

import '../../../api/routes/taxes_routes.dart';
import '../../../models/month_taxes_simple.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<MonthTaxesSimple> months);

abstract class GetTaxesByYearUseCaseProtocol {
  void execute({@required String year, Success success, Failure failure});
}

class GetTaxesByYearUseCase extends GetTaxesByYearUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  GetTaxesByYearUseCase({@required this.routes});

  @override
  void execute({@required String year, Success success, Failure failure}) {
    routes.getTaxesByYear(
      year: year,
      success: (result) {
        try {
          final months = List<MonthTaxesSimple>.from(result.map((month) => MonthTaxesSimple.fromMap(month)));

          success?.call(months);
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
