import 'package:flutter/widgets.dart';

import '../../api/routes/subscription_verify.dart';
import 'subscription_view_controller.dart';
import 'subscription_view_model.dart';
import 'uses_case/subscription_verify_use_case.dart';

class SubscriptionFactory {
  static StatefulWidget subscription() {
    final routes = SubscriptionVerifyRoutes();
    final useCase = SubscriptionVerifyUseCase(routes: routes);
    final viewModel = SubscriptionViewModel(useCase: useCase);

    return SubscriptionViewController(viewModel: viewModel);
  }
}
