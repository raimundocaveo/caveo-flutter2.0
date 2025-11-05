import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/screens/forms/empresa/empresa_form.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/utils/launch_url.dart';
import '../../../support/components/dialog_confirmation_message.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/app_routes.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../bank_data/di/bank_data_factory.dart';
import '../../profile/profile_account_factory.dart';
import '../../wallet/wallet/wallet_view_controller.dart';
import '../registration_steps/registration_steps_view_controller.dart';
import '../signature/signature_view_controller.dart';
import 'menu_view.dart';

abstract class MenuProtocol extends MenuViewModelProtocol {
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
  void verifyIfUserHasBankingAccount();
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
    widget.viewModel.verifyIfUserHasBankingAccount();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return MenuView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onTapBank = () {
      EventTrigger.triggerEvent(event: Event.visualizouDadosBancarios);
      context.push(BankDataFactory.route);
    };

    widget.viewModel.onTapRegistrationSteps = () {
      EventTrigger.triggerEvent(
          event: Event.visualizouProgressoSituacaoCadastro);

      context.push(RegistrationStepsViewController.route);
    };

    widget.viewModel.onTapCompanyWallet = (document) {
      EventTrigger.triggerEvent(event: Event.visualizouDocumentos);

      Navigator.pushNamed(context, WalletViewController.route,
          arguments: document);
    };

    widget.viewModel.onTapCustomers = () {
      EventTrigger.triggerEvent(event: Event.visualizouClientes);

      context.push(AppRoutes.payer);
    };

    widget.viewModel.showStatusCompany = () {
      context.push(RegistrationStepsViewController.route);
    };

    widget.viewModel.onTapHelpMe = () {
      EventTrigger.triggerEvent(event: Event.visualizouAjuda);
      Provider.of<AuthService>(context, listen: false)
          .whatsAppNumber()
          .then((link) => LaunchUrl.launchInBrowser(link));
    };

    widget.viewModel.onTapMyData = () {
      EventTrigger.triggerEvent(event: Event.visualizouPerfil);

      context.push(ProfileAccountFactory.route);
    };

    widget.viewModel.onTapMyWallet = (enterpriseId) {
      EventTrigger.triggerEvent(event: Event.visualizouDocumentos);

      Navigator.pushNamed(context, WalletViewController.route,
          arguments: enterpriseId);
    };

    widget.viewModel.onTapSendDocuments = (user) {
      EventTrigger.triggerEvent(event: Event.visualizouColetaDocumentos);

      context.push('/onboarding', extra: user);
    };

    widget.viewModel.onTapSign = () {
      EventTrigger.triggerEvent(event: Event.visualizouAssinatura);

      context.push(SignatureViewController.route);
    };

    widget.viewModel.onTapSignOut = () {
      showDefaultBottomSheet(
        context: context,
        hasDeleteButton: true,
        height: 232,
        title: l10n.wantToLeaveLabel,
        confirmButtonLabel: l10n.confirmInputTitle,
        onTapConfirmButton: () {
          widget.viewModel.removeSession();
        },
        onTapCancelButton: () => context.pop(),
      );
    };

    widget.viewModel.onTapCompanyRegister = () {
      context.push(CompanyForm.route);
    };

    widget.viewModel.onFailureGetProfile = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          context: context,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: context.pop,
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
            onPressed: () => context.pop(),
            title: l10n.documentsHaveNotYetBeenRegisteredMessage,
            subtitle: l10n.documentSessionUnavailableMessage,
          );
        },
      );
    };
  }
}
