import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import 'renewal_subscription_view.dart';

abstract class RenewalSubscriptionProtocol extends RenewalSubscriptionViewModelProtocol {
  void getWebViewLink();
  void Function(String error)? onFailureGetLink;
  void Function()? onSuccessRenewalSubscription;
}

class RenewalSubscriptionViewModelController extends StatefulWidget {
  final RenewalSubscriptionProtocol viewModel;

  const RenewalSubscriptionViewModelController({super.key, required this.viewModel});

  @override
  State<RenewalSubscriptionViewModelController> createState() => _RenewalSubscriptionViewModelControllerState();
}

class _RenewalSubscriptionViewModelControllerState extends State<RenewalSubscriptionViewModelController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getWebViewLink();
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
      final l10n = Localize.instance.l10n;

      Navigator.pop(context);
      showDefaultDialog(
        content: error,
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };
  }
}
