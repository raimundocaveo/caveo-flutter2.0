import 'package:flutter/widgets.dart';

import '../../api/routes/taxes_routes.dart';
import 'month_taxes/month_taxes_view_controller.dart';
import 'month_taxes/month_taxes_view_model.dart';
import 'use_cases/get_taxes_by_month_use_case.dart';
import 'use_cases/get_taxes_by_year_use_case.dart';
import 'year_taxes/year_taxes_view_controller.dart';
import 'year_taxes/year_taxes_view_model.dart';

export 'month_taxes/month_taxes_view_controller.dart';
export 'year_taxes/year_taxes_view_controller.dart';

class TaxesFactory {
  static StatefulWidget monthTaxes() {
    final routes = TaxesRoutes();
    final useCase = GetTaxesByMonthUseCase(routes: routes);
    final viewModel = MonthTaxesViewModel(getTaxesByMonthUseCase: useCase);

    return MonthTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget yearTaxes({@required DateTime year}) {
    final routes = TaxesRoutes();
    final useCase = GetTaxesByYearUseCase(routes: routes);
    final viewModel = YearTaxesViewModel(year: year, getTaxesByYearUseCase: useCase);

    return YearTaxesViewController(viewModel: viewModel);
  }
}
