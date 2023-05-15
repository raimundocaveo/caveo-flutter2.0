import 'package:flutter/widgets.dart';

import '../../api/routes/signature_routes.dart';
import '../../support/utils/constants.dart';
import 'renewal_subscription/renewal_subscription_view_controller.dart';
import 'renewal_subscription/renewal_subscription_view_model.dart';
import 'use_cases/get_renewal_link_use_case.dart';

class RenewalSubscriptionFactory {
  static const String route = '/renewal_subscription';

  static StatefulWidget renewalSubscription() {
    final routes = SignatureRoutes();
    final getRenewalLinkUseCase = GetRenewalLinkUseCase(routes: routes);
    final viewModel = RenewalSubscriptionViewModel(getRenewalLinkUseCase: getRenewalLinkUseCase);

    return RenewalSubscriptionViewModelController(key: Constants.debugUniqueKey, viewModel: viewModel);
  }
}
