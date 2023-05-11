import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import '../../subscription/subscription_view_controller.dart';
import 'renewal_subscription_view.dart';

abstract class RenewalSubscriptionProtocol extends RenewalSubscriptionViewModelProtocol {
  void getLinkWebView();
  void Function(String error)? onFailureGetLink;
  void Function(String error)? onFailure;
  void Function()? onSuccessRenewalSubscription;
}

class RenewalSubscriptionViewModelController<ViewModel extends RenewalSubscriptionProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const RenewalSubscriptionViewModelController({super.key, required this.viewModel});

  @override
  State<RenewalSubscriptionViewModelController> createState() => _RenewalSubscriptionViewModelControllerState();
}

class _RenewalSubscriptionViewModelControllerState extends State<RenewalSubscriptionViewModelController> {
  @override
  void initState() {
    widget.viewModel.getLinkWebView();
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RenewalSubscriptionView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessRenewalSubscription = () {
      Navigator.pushNamedAndRemoveUntil(context, HomeFactory.route, ModalRoute.withName('/'));
    };

    widget.viewModel.onFailureGetLink = (error) {
      Navigator.popAndPushNamed(
        context,
        arguments: error,
        SubscriptionViewController.route,
      );
    };

    widget.viewModel.onFailure = (error) {
      final l10n = Localize.instance.l10n;

      Navigator.pop(context);

      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };
  }
}
