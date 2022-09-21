import 'package:flutter/material.dart';

import 'subscription_view_controller.dart';
import 'uses_case/subscription_verify_use_case.dart';

class SubscriptionViewModel extends SubscriptionProtocol {
  final SubscriptionVerifyUseCaseProtocol useCase;

  SubscriptionViewModel({@required this.useCase});

  @override
  void didTapPage() {
    onTapSignOut?.call();
  }
}
