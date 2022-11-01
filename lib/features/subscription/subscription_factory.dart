import 'package:flutter/widgets.dart';

import '../../api/routes/subscription_verify.dart';
import 'subscription_view_controller.dart';
import 'subscription_view_model.dart';
import 'uses_case/subscription_verify_use_case.dart';
import 'uses_case/support_info_use_case.dart';

class SubscriptionFactory {
  static StatefulWidget subscription({String? message}) {
    final routes = SubscriptionVerifyRoutes();
    final verifyUseCase = SubscriptionVerifyUseCase(routes: routes);
    final infoUseCase = SupportInfoUseCase(routes: routes);
    final viewModel = SubscriptionViewModel(
      verifyUseCase: verifyUseCase,
      infoUseCase: infoUseCase,
      message: message,
    );

    return SubscriptionViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }
}
