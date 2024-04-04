import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/services/auth_service.dart';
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

abstract class RegistrationStepsProtocol extends RegistrationStepsViewModelProtocol {
  void loadContent();
  void didTapAgreeWarning();
  void didTapSupport();

  set lottieController(AnimationController controller);

  void Function()? goToHome;
  void Function()? goToScheduling;
  void Function()? goToWhatsAppSupport;
  void Function()? showAgreementDialog;
  void Function()? showHasScheduleDialog;
  void Function(String document)? goToMyWallet;
  void Function(String error)? onFailureRequest;
}

class RegistrationStepsViewController extends StatefulWidget {
  static const String route = '/registration_steps';

  const RegistrationStepsViewController({super.key, required this.viewModel});

  final RegistrationStepsProtocol viewModel;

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

    widget.viewModel.goToHome = () {
      Navigator.pushNamed(context, HomeFactory.route);
    };

    widget.viewModel.goToScheduling = () {
      Navigator.pushNamed(context, SchedulingFactory.schedulingHomeRoute);
    };

    widget.viewModel.goToMyWallet = (enterpriseId) {
      EventTrigger.triggerEvent(event: Event.visualizou_documentos);

      Navigator.pushNamed(context, WalletViewController.route, arguments: enterpriseId);
    };

    widget.viewModel.goToWhatsAppSupport = () {
      EventTrigger.triggerEvent(event: Event.visualizou_ajuda);

      // TODO : Implement UseCase for this next MR
      final authService = Provider.of<AuthService>(context, listen: false);
      authService.whatsAppNumber().then((link) => LaunchUrl.launchInBrowser(link));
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

    widget.viewModel.showAgreementDialog = () {
      showDefaultBottomSheet(
        title: 'Vínculo PJ no CRM',
        height: 500,
        message:
            'Olá Dr(a)! Gostaríamos de informar a importância de realizar o vinculo da sua empresa no CRM. Se ainda não realizou, nos chame no suporte que te auxiliamos.',
        iconPath: Constants.imgNotificationPath,
        confirmButtonLabel: 'Estou Ciente',
        cancelButtonLabel: 'Entrar em Contato',
        onTapConfirmButton: () {
          Navigator.of(context).pop();
          widget.viewModel.didTapAgreeWarning();
        },
        onTapCancelButton: widget.viewModel.didTapSupport,
      );
    };

    widget.viewModel.onFailureRequest = (error) {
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
