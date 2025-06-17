import 'package:flutter/material.dart';

import '../../../shared/utils/launch_url.dart';
import '../../../support/components/default_dialog.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import '../../scheduling/di/scheduling_factory.dart';
import '../../wallet/wallet/wallet_view_controller.dart';
import 'registration_steps_view.dart';

abstract class RegistrationStepsProtocol
    extends RegistrationStepsViewModelProtocol {
  void loadContent();
  void didTapAgreeWarning();
  void didTapSupport();

  set lottieController(AnimationController controller);

  VoidCallback? goToHome;
  VoidCallback? goToScheduling;
  VoidCallback? onFailureLaunchUrl;
  VoidCallback? showAgreementDialog;
  VoidCallback? showSelectedCitiesAgreementDialog;
  VoidCallback? showHasScheduleDialog;

  void Function(String document)? goToMyWallet;
  void Function(String error)? onFailureRequest;
  void Function(String link)? goToExternalLink;
}

class RegistrationStepsViewController extends StatefulWidget {
  static const String route = '/registration_steps';

  const RegistrationStepsViewController({super.key, required this.viewModel});

  final RegistrationStepsProtocol viewModel;

  @override
  State<RegistrationStepsViewController> createState() =>
      _RegistrationStepsViewControllerState();
}

class _RegistrationStepsViewControllerState
    extends State<RegistrationStepsViewController>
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

    widget.viewModel.goToHome = () {
      Navigator.popUntil(context, ModalRoute.withName(HomeFactory.route));
    };

    widget.viewModel.goToScheduling = () {
      Navigator.pushNamed(context, SchedulingFactory.schedulingHomeRoute);
    };

    widget.viewModel.goToMyWallet = (enterpriseId) {
      EventTrigger.triggerEvent(event: Event.visualizou_documentos);

      Navigator.pushNamed(context, WalletViewController.route,
          arguments: enterpriseId);
    };

    widget.viewModel.goToExternalLink = (link) {
      LaunchUrl.launchInBrowser(link);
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

      /*showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        elevation: 0,
        builder: (_) {
          return DefaultDialog(
            title: l10n.alertStepsCertificateEmittedMessage,
            description: l10n.alertStepsCertificateEmittedDescription,
            textConfirm: l10n.defaultUnderstoodInputTitle,
            onConfirm: () => Navigator.of(context).pop(),
          );
        },
      );*/
    };

    widget.viewModel.showAgreementDialog = () {
      showDefaultBottomSheet(
        height: 500,
        title: l10n.alertStepsDocumentsLinkMessage,
        message: l10n.alertStepsDocumentsLinkDescription,
        iconPath: Constants.imgNotificationPath,
        confirmButtonLabel: l10n.alertIAgreeInputTitle,
        cancelButtonLabel: l10n.alertMakeContactInputTitle,
        onTapConfirmButton: () {
          Navigator.of(context).pop();
          widget.viewModel.didTapAgreeWarning();
        },
        onTapCancelButton: () {
          Navigator.of(context).pop();
          widget.viewModel.didTapSupport();
        },
      );
    };

    widget.viewModel.showSelectedCitiesAgreementDialog = () {
      showDefaultBottomSheet(
        height: 584,
        title: l10n.alertStepsDocumentsLinkMessage,
        message: l10n.alertSelectedCitiesDocumentsLinkDescription,
        iconPath: Constants.imgNotificationPath,
        confirmButtonLabel: l10n.alertIAgreeInputTitle,
        cancelButtonLabel: l10n.alertMakeContactInputTitle,
        onTapConfirmButton: () {
          Navigator.of(context).pop();
          widget.viewModel.didTapAgreeWarning();
        },
        onTapCancelButton: () {
          widget.viewModel.didTapSupport();
        },
      );
    };

    widget.viewModel.onFailureRequest = (error) {
      showDefaultBottomSheet(
        height: 440,
        message: error,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureLaunchUrl = () {
      showDefaultBottomSheet(
        height: 400,
        message: l10n.alertFailureLaunchUrlMessage,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };
  }
}
