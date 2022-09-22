import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import 'registration_steps_view.dart';

abstract class RegistrationStepsProtocol extends RegistrationStepsViewModelProtocol {
  void Function(String error) onFailureGetStepRegistration;

  void getStepRegistration();
  void buildTimeline();
}

class RegistrationStepsViewController<ViewModel extends RegistrationStepsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/registration_steps';

  const RegistrationStepsViewController({Key key, this.viewModel}) : super(key: key);

  @override
  State<RegistrationStepsViewController> createState() => _RegistrationStepsViewControllerState();
}

class _RegistrationStepsViewControllerState extends State<RegistrationStepsViewController> {
  @override
  void initState() {
    _bind();
    widget.viewModel.getStepRegistration();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationStepsView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureGetStepRegistration = (error) {
      final l10n = Localize.instance.l10n;

      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };
  }
}
