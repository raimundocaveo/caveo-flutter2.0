import 'package:flutter/material.dart';

import '../../../api/routes/subscription_verify.dart';
import '../../../models/subscription.dart';

typedef Failure = void Function(String error);
typedef Success = void Function(Subscription subscription);

abstract class SubscriptionVerifyUseCaseProtocol {
  void execute({Success success, Failure failure});
}

class SubscriptionVerifyUseCase extends SubscriptionVerifyUseCaseProtocol {
  SubscriptionVerifyRoutesProtocol routes;

  SubscriptionVerifyUseCase({@required this.routes});

  @override
  void execute({Success success, Failure failure}) {
    routes.getSubscription(
      success: (result) {
        final subscription = Subscription.fromMap(result);
        success?.call(subscription);
      },
      failure: (error) {
        failure?.call(error.message);
      },
    );
  }
}
