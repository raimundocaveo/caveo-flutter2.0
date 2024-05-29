import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/screens/forms/empresa/empresa_form.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../bank_data/di/bank_data_factory.dart';
import '../../client_flow/select_client/select_client_view_controller.dart';
import '../../nps/nps_factory.dart';
import '../../onboarding/onboarding_factory.dart';
import '../../profile/profile_account_factory.dart';
import '../../wallet/wallet/wallet_view_controller.dart';
import '../registration_steps/registration_steps_view_controller.dart';
import '../signature/signature_view_controller.dart';
import 'menu_view.dart';

abstract class MenuProtocol extends MenuViewModelProtocol {
  /// TODO: Remover depois que tiver pronto
  void Function()? onTapNps;

  void Function()? onTapBank;
  void Function()? onTapSign;
  void Function()? onTapHelpMe;
  void Function()? onTapMyData;
  void Function()? onTapSignOut;
  void Function()? onTapCustomers;
  void Function()? onTapCompanyRegister;
  void Function()? showEmptyWalletDialog;
  void Function()? onTapRegistrationSteps;
  void Function(String document)? onTapMyWallet;
  void Function(Myself user)? onTapSendDocuments;
  void Function(String error)? onFailureGetProfile;
  void Function(String document)? onTapCompanyWallet;
  void Function()? showStatusCompany;

  void getProfile();
  void removeSession();
}

class MenuViewController extends StatefulWidget {
  final MenuProtocol viewModel;

  const MenuViewController({super.key, required this.viewModel});

  @override
  State<MenuViewController> createState() => _MenuViewControllerState();
}

class _MenuViewControllerState extends State<MenuViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.getProfile();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return MenuView(viewModel: widget.viewModel);
  }

  //TODO :  Por hora os trigger dos eventos ficaram aqui, futuramente serão colocados nos initStates de cada view.
  void _bind() {
    final l10n = Localize.instance.l10n;

    /// TODO: Remover depois que tiver pronto
    widget.viewModel.onTapNps = () {
      showDefaultBottomSheet(
        height: 530,
        svgHeight: 208,
        title: 'Está curtindo nosso app?',
        message:
            'Faça uma avaliação da sua experiência. O seu feedback é muito importante para nós melhorarmos cada vez mais.',
        iconPath: Constants.imgEvaluatePath,
        confirmButtonLabel: 'Avaliar',
        cancelButtonLabel: 'Avaliar depois',
        onTapConfirmButton: () {
          Navigator.of(context).pop();

          /// TODO: Navegar para NPS
          Navigator.pushNamed(context, NpsFactory.route);
        },
        onTapCancelButton: () {
          Navigator.of(context).pop();
        },
      );

      // Navigator.pushNamed(context, BankDataFactory.route);
    };

    widget.viewModel.onTapBank = () {
      EventTrigger.triggerEvent(event: Event.visualizou_dados_bancarios);
      Navigator.pushNamed(context, BankDataFactory.route);
    };

    widget.viewModel.onTapRegistrationSteps = () {
      EventTrigger.triggerEvent(event: Event.visualizou_progresso_situacao_cadastro);

      Navigator.pushNamed(context, RegistrationStepsViewController.route);
    };

    widget.viewModel.onTapCompanyWallet = (document) {
      EventTrigger.triggerEvent(event: Event.visualizou_documentos);

      Navigator.pushNamed(context, WalletViewController.route, arguments: document);
    };

    widget.viewModel.onTapCustomers = () {
      EventTrigger.triggerEvent(event: Event.visualizou_clientes);

      Navigator.pushNamed(context, SelectClientViewController.route);
    };

    widget.viewModel.showStatusCompany = () {
      Navigator.pushNamed(context, RegistrationStepsViewController.route);
    };

    widget.viewModel.onTapHelpMe = () {
      EventTrigger.triggerEvent(event: Event.visualizou_ajuda);
      // TODO : Implement UseCase for this next MR
      Provider.of<AuthService>(context, listen: false).whatsAppNumber().then((link) => LaunchUrl.launchInBrowser(link));
    };

    widget.viewModel.onTapMyData = () {
      EventTrigger.triggerEvent(event: Event.visualizou_perfil);

      Navigator.pushNamed(context, ProfileAccountFactory.route);
    };

    widget.viewModel.onTapMyWallet = (enterpriseId) {
      EventTrigger.triggerEvent(event: Event.visualizou_documentos);

      Navigator.pushNamed(context, WalletViewController.route, arguments: enterpriseId);
    };

    widget.viewModel.onTapSendDocuments = (user) {
      EventTrigger.triggerEvent(event: Event.visualizou_coleta_documentos);

      Navigator.pushNamed(context, OnboardingFactory.documentSendRoute, arguments: user);
    };

    widget.viewModel.onTapSign = () {
      EventTrigger.triggerEvent(event: Event.visualizou_assinatura);

      Navigator.pushNamed(context, SignatureViewController.route);
    };

    widget.viewModel.onTapSignOut = () {
      showDefaultBottomSheet(
        hasDeleteButton: true,
        height: 232,
        title: l10n.wantToLeaveLabel,
        confirmButtonLabel: l10n.confirmInputTitle,
        onTapConfirmButton: () {
          widget.viewModel.removeSession();
        },
        onTapCancelButton: () => Navigator.pop(context),
      );
    };

    widget.viewModel.onTapCompanyRegister = () {
      Navigator.pushNamed(context, CompanyForm.route);
    };

    widget.viewModel.onFailureGetProfile = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.showEmptyWalletDialog = () {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (_) {
          return DialogConfirmMessage(
            isCancelButtonDisabled: true,
            textButtonConfirm: l10n.comeBackLabel,
            onPressed: () => Navigator.pop(context),
            title: l10n.documentsHaveNotYetBeenRegisteredMessage,
            subtitle: l10n.documentSessionUnavailableMessage,
          );
        },
      );
    };
  }
}
