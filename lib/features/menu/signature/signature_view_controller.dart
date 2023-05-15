import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../../subscription/subscription_view_controller.dart';
import 'signature_view.dart';

abstract class SignatureProtocol extends SignatureViewModelProtocol {
  void getLinkWebView();
  void Function(String error)? onFailureGetLink;
  void Function(String error)? onFailure;
}

class SignatureViewController<ViewModel extends SignatureProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/signature';

  const SignatureViewController({super.key, required this.viewModel});

  @override
  State<SignatureViewController> createState() => _SignatureViewControllerState();
}

class _SignatureViewControllerState extends State<SignatureViewController> {
  @override
  void initState() {
    widget.viewModel.getLinkWebView();
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SignatureView(viewModel: widget.viewModel);
  }

  void _bind() {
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
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };
  }
}
