import 'package:flutter/material.dart';

import '../../../support/components/default_dialog.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../scheduling/di/scheduling_factory.dart';
import '../../wallet/wallet/wallet_view_controller.dart';
import 'registration_steps_view.dart';

abstract class RegistrationStepsProtocol extends RegistrationStepsViewModelProtocol {
  void loadContent();

  set lottieController(AnimationController controller);

  void Function()? goToScheduling;
  void Function()? showHasScheduleDialog;
  void Function(String document)? goToMyWallet;
  void Function(String error)? onFailureRequest;
}

class RegistrationStepsViewController<ViewModel extends RegistrationStepsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/registration_steps';

  const RegistrationStepsViewController({super.key, required this.viewModel});

  @override
  State<RegistrationStepsViewController> createState() => _RegistrationStepsViewControllerState();
}

class _RegistrationStepsViewControllerState extends State<RegistrationStepsViewController>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
    widget.viewModel.lottieController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    widget.viewModel.lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationStepsView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.goToScheduling = () {
      Navigator.pushNamed(context, SchedulingFactory.schedulingHomeRoute);
    };

    widget.viewModel.goToMyWallet = (enterpriseId) {
      EventTrigger.triggerEvent(event: Event.visualizou_documentos);

      Navigator.pushNamed(context, WalletViewController.route, arguments: enterpriseId);
    };

    widget.viewModel.showHasScheduleDialog = () {
      showDialog(
        context: context,
        builder: (_) {
          return DefaultDialog(
            title: l10n.alertStepsCertificateEmittedMessage,
            description: l10n.alertStepsCertificateEmittedDescription,
            textConfirm: l10n.defaultUnderstoodInputTitle,
            onConfirm: () => Navigator.of(context).pop(),
          );
        },
      );
    };
    widget.viewModel.onFailureRequest = (error) {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };
  }
}
