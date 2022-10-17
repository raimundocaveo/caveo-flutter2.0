import 'package:flutter/material.dart';

import '../../api/routes/subscription_verify.dart';
import '../../features/subscription/subscription_view_controller.dart';
import '../../features/subscription/uses_case/subscription_verify_use_case.dart';
import '../../shared/services/auth_service.dart';
import '../extensions/dialog_extension.dart';
import 'localize.dart';

class SubscriptionManage {
  static void stepPage(BuildContext context) {
    final routes = SubscriptionVerifyRoutes();
    final useCase = SubscriptionVerifyUseCase(routes: routes);
    final authService = AuthService();
    final l10n = Localize.instance.l10n;
    final predicate = ModalRoute.withName('/');

    useCase.execute(
      success: (sub) {
        if (sub.isSubscriptionActive) return;

        Navigator.pushNamedAndRemoveUntil(context, SubscriptionViewController.route, predicate);
        authService.logout();
      },
      failure: (error) {
        StaticDialog.show(content: error, headTitle: l10n.unsuccessfulRequest, context: context);
      },
    );
  }
}
