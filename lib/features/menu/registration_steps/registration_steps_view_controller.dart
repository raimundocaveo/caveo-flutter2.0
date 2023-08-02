import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'registration_steps_view.dart';

abstract class RegistrationStepsProtocol extends RegistrationStepsViewModelProtocol {
  void Function(String error)? onFailureGetStepRegistration;
  void getStepRegistration();
}

class RegistrationStepsViewController<ViewModel extends RegistrationStepsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/registration_steps';

  const RegistrationStepsViewController({super.key, required this.viewModel});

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

      showDefaultBottomSheet(
        height: 440,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };
  }
}
