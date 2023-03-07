import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/providers/home_app_provider.dart';
import '../../../shared/screens/auth/login.dart';
import '../../../shared/screens/bank/bank_view.dart';
import '../../../shared/screens/forms/empresa/empresa_form.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/components/default_snackbar.dart';
import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../client_flow/select_client/select_client_view_controller.dart';
import '../../onboarding/onboarding_factory.dart';
import '../../profile/profile_account_factory.dart';
import '../../wallet/wallet/wallet_view_controller.dart';
import '../registration_steps/registration_steps_view_controller.dart';
import '../signature/signature_view_controller.dart';
import 'menu_view.dart';

abstract class MenuProtocol extends MenuViewModelProtocol {
  void Function()? onTapBank;
  void Function()? onTapSign;
  void Function()? onTapHelpMe;
  void Function()? onTapSignOut;
  void Function()? onTapMyData;
  void Function()? onTapCustomers;
  void Function()? onSucessStopBilling;
  void Function()? onTapCompanyRegister;
  void Function()? showEmptyWalletDialog;
  void Function()? onTapMoreInformations;
  void Function()? onTapCompanyRegistration;
  void Function(String document)? onTapMyWallet;
  void Function(Myself user)? onTapSendDocuments;
  void Function(String error)? onFailureGetProfile;
  void Function(String error)? onFailureStopBilling;
  void Function(String document)? onTapCompanyWallet;

  void getProfile();
}

class MenuViewController<ViewModel extends MenuProtocol> extends StatefulWidget {
  final ViewModel viewModel;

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

    widget.viewModel.onTapBank = () {
      EventTrigger.triggerEvent(event: Event.visualizou_dados_bancarios);
      Navigator.pushNamed(context, BankView.route);
    };

    widget.viewModel.onTapCompanyRegistration = () {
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

      Navigator.pushNamed(context, OnboardingFactory.onboardingRoute, arguments: user);
    };

    widget.viewModel.onTapSign = () {
      EventTrigger.triggerEvent(event: Event.visualizou_assinatura);

      Navigator.pushNamed(context, SignatureViewController.route);
    };

    widget.viewModel.onTapCompanyRegister = () {
      Navigator.pushNamed(context, CompanyForm.route);
    };

    widget.viewModel.onTapMoreInformations = () {
      if (mounted) {
        showDefaultDialog(
          content: l10n.disableCompanyLabel,
          headTitle: l10n.disableCompanyLabel,
        );
      }
    };

    widget.viewModel.onTapSignOut = () {
      showDefaultBottomSheet(
        onTapConfirmButton: _logout,
        title: l10n.wantToLeaveLabel,
        onTapCancelButton: () => Navigator.pop(context),
      );
    };

    widget.viewModel.onFailureGetProfile = (error) {
      if (mounted) {
        showDefaultDialog(
          content: error,
          headTitle: l10n.tryAgainLater,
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

    widget.viewModel.onSucessStopBilling = () {
      _showSnackBar(message: l10n.changeCompletedMessage);
    };

    widget.viewModel.onFailureStopBilling = (error) {
      _showSnackBar(message: error);
    };
  }

  void _showSnackBar({required String message}) {
    ScaffoldMessenger.of(context).showSnackBar(DefaultSnackBar.message(message));
  }

  void _logout() {
    //TODO : Remove Provider on the next MR
    final authService = Provider.of<AuthService>(context, listen: false);
    final homeAppProvider = Provider.of<HomeAppProvider>(context, listen: false);

    authService.logout().whenComplete(() {
      homeAppProvider.resetTaxesCounter();
      final predicate = ModalRoute.withName('/');

      Navigator.pushNamedAndRemoveUntil(context, Login.route, predicate);
    });
  }
}
