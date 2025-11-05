import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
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

      context.pop();

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: context.pop,
      );
    };
  }
}
