import 'package:flutter/material.dart';

import '../../api/routes/subscription_verify.dart';
import '../../features/subscription/subscription_view_controller.dart';
import '../../features/subscription/uses_case/subscription_verify_use_case.dart';
import '../../shared/services/auth_service.dart';

class SubscriptionManage {
  static void stepPage(BuildContext context) {
    final routes = SubscriptionVerifyRoutes();
    final useCase = SubscriptionVerifyUseCase(routes: routes);
    final authService = AuthService();

    useCase.execute(
        success: (sub) {
          if (sub.isSubscriptionActive == false) {
            Navigator.pushNamed(context, SubscriptionViewController.route);
            authService.logout();
          }
        },
        failure: (error) {});
  }
}
