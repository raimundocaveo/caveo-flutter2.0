import 'package:flutter/widgets.dart';

import 'month_taxes/month_taxes_view_controller.dart';
import 'month_taxes/month_taxes_view_model.dart';

export 'month_taxes/month_taxes_view_controller.dart';

class TaxesFactory {
  static StatefulWidget monthTaxes() {
    final viewModel = MonthTaxesViewModel();

    return MonthTaxesViewController(viewModel: viewModel);
  }
}
