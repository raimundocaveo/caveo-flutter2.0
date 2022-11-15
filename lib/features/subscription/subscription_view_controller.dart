import 'package:flutter/material.dart';

import '../../shared/screens/auth/login.dart';
import '../../shared/utils/launch_url.dart';
import '../../support/extensions/dialog_extension.dart';
import '../../support/utils/localize.dart';
import 'subscription_view.dart';

abstract class SubscriptionProtocol extends SubscriptionViewModelProtocol {
  void getWhatsAppNumber();

  void Function()? onTapSignOut;
  void Function(String error)? onFailure;
  void Function(String url)? onTapWhatsApp;
}

class SubscriptionViewController extends StatefulWidget {
  final SubscriptionProtocol viewModel;
  static const String route = '/subscription';

  const SubscriptionViewController({super.key, required this.viewModel});

  @override
  State<SubscriptionViewController> createState() => _SubscriptionViewControllerState();
}

class _SubscriptionViewControllerState extends State<SubscriptionViewController> {
  @override
  void initState() {
    widget.viewModel.getWhatsAppNumber();
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SubscriptionView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapSignOut = () {
      Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (context) => const Login()), ModalRoute.withName('/'));
    };

    widget.viewModel.onFailure = (error) {
      final l10n = Localize.instance.l10n;

      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.onTapWhatsApp = (url) {
      LaunchUrl.launchInBrowser(url);
    };
  }
}
