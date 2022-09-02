import 'package:flutter/material.dart';

import 'billing/billing_view_controller.dart';
import 'billing/billing_view_model.dart';

class BillingFactory {
  static StatefulWidget billing(String pdf) {
    final viewModel = BillingMonthViewModel(pdf: pdf);

    return BillingMonthViewController(viewModel: viewModel);
  }
}
