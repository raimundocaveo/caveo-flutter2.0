import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../shared/screens/auth/reset-password.dart';
import '../../../shared/services/auth_service.dart';
import '../../../shared/services/storage_service.dart';
import '../../../shared/utils/input.dart';
import '../../../shared/utils/validators.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/app_routes.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../../banking/banking_factory.dart';
import '../../banking/use_cases/get_bank_account_status_use_case.dart';
import '../../home/home_factory.dart';
import '../../permissions/ui/viewmodel/permissions_viewmodel.dart';
import '../../subscription/subscription_view_controller.dart';
import '../../terms/terms_viewmodel.dart';
import 'sign_in_view.dart';

abstract class SignInProtocol extends SignInViewModelProtocol {
  bool Function()? verifyKeyboard;
  void Function()? onSuccessSignIn;
  void Function()? onTapSubscription;
  void Function()? onTapResetPassword;
  void Function()? onTapPasswordRecovery;
  void Function()? showLoginWithBiometry;
  void Function(String message)? onFailureSignIn;

  void verifySavedCredentials();
}

class SignInViewController extends StatefulWidget {
  final SignInProtocol viewModel;

  const SignInViewController({super.key, required this.viewModel});

  @override
  State<SignInViewController> createState() => _SignInViewControllerState();
}

class _SignInViewControllerState extends State<SignInViewController> {
  final recoveryTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.verifySavedCredentials();
  }

  @override
  void dispose() {
    recoveryTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SignInView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onTapPasswordRecovery = () {
      _showPasswordRecoveryDialog();
    };

    widget.viewModel.onTapSubscription = () {
      Navigator.pushNamedAndRemoveUntil(
          context, SubscriptionViewController.route, ModalRoute.withName('/'));
    };

    widget.viewModel.onTapResetPassword = () {
      Navigator.pushNamedAndRemoveUntil(
          context, ResetPassword.route, ModalRoute.withName('/'));
    };

    widget.viewModel.onFailureSignIn = (message) {
      if (mounted) {
        showDefaultBottomSheet(
          title: l10n.alertOpsTitle,
          iconPath: Constants.icError3d,
          message: message,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.onSuccessSignIn = () async {
      final storage = context.read<StorageService>();
      final permissionsViewModel = context.read<PermissionsViewModel>();
      final termsViewModel = context.read<TermsViewModel>();
      final isFirstTimeSeeingOnboardingBankingStorage =
          await storage.getSecureValue(
              key: Constants.isFirstTimeSeeingOnboardingBankingStorage);
      final bankAccountStatus =
          await GetBankAccountStatusUseCase(routes: BankingRoutes())
              .getBankAccountStatus();

      final locationResult = await permissionsViewModel.getLocationPermission();
      final activityResult = await permissionsViewModel.getActivityPermission();

      final hasLocation =
          locationResult.fold((success) => success, (failure) => false);
      final hasActivity =
          activityResult.fold((success) => success, (failure) => false);
      final allGranted =
          Platform.isIOS ? (hasLocation && hasActivity) : hasLocation;

      if (!allGranted) {
        if (!mounted) return;
        await Navigator.pushReplacementNamed(context, AppRoutes.permissions);
        return;
      }

      await termsViewModel.loadCommand.execute();
      final hasUnsignedTerms = termsViewModel.terms.isNotEmpty;
      if (hasUnsignedTerms) {
        if (!mounted) return;
        await Navigator.pushReplacementNamed(context, AppRoutes.terms);
        return;
      }

      if (!mounted) return;

      if (bankAccountStatus != BankAccountStatusEnum.pendingFaceRecognition &&
              bankAccountStatus != BankAccountStatusEnum.pendingContractSign ||
          isFirstTimeSeeingOnboardingBankingStorage == 'false') {
        await Navigator.pushReplacementNamed(context, HomeFactory.route);
        return;
      }

      if (isFirstTimeSeeingOnboardingBankingStorage == null) {
        await storage.setSecureValue(
            key: Constants.isFirstTimeSeeingOnboardingBankingStorage,
            value: 'false');
      }

      if (!mounted) return;

      await Navigator.pushReplacementNamed(
          context, BankingFactory.onboardingBankingRoute);
    };

    widget.viewModel.verifyKeyboard = () {
      return MediaQuery.of(context).viewInsets.bottom != 0;
    };
  }

  /* TODO : Esse método sera removido quando tivermos o design da nova tela de password recovery
   por hora deixamos esse trecho de código da parte legado que já estava funcionando */
  void _showPasswordRecoveryDialog() {
    final l10n = Localize.instance.l10n;
    final recoveryFormKey = GlobalKey<FormState>();
    EventTrigger.triggerEvent(event: Event.visualizou_recuperar_senha);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Form(
          key: recoveryFormKey,
          child: AlertDialog(
            title: Text(l10n.signInRecoveryPasswordLabel,
                style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16.0),
                ClearableInput(
                  onCleared: () {
                    recoveryTextController.clear();
                  },
                  labelText: l10n.signInTypeYourEmailLabel,
                  controller: recoveryTextController,
                  validator: (String? value) {
                    if (value!.isEmpty) {
                      return l10n.signInTypeEmailInputTitle;
                    }
                    if (!Validator.isEmail(value.trim())) {
                      return l10n.signInInvalidEmaiTitleError;
                    }
                  },
                )
              ],
            ),
            actions: <Widget>[
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.black),
                child: Text(l10n.signInCancelInputTitle,
                    style: AppFonts.golosTextSemiBold(16, AppColors.grey01)),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.black),
                child: Text(l10n.signInIGetItInputTitle,
                    style: AppFonts.golosTextRegular(18, AppColors.grey01)),
                onPressed: () {
                  if (recoveryFormKey.currentState?.validate() == true) {
                    final authService =
                        Provider.of<AuthService>(context, listen: false);
                    recoveryFormKey.currentState?.save();
                    authService
                        .passwordReset(recoveryTextController.text.trim())
                        .then((hasEmail) {
                      Navigator.of(context).pop();

                      if (hasEmail) {
                        showDefaultBottomSheet(
                          title: l10n.almostThereTitle,
                          message: l10n.successPasswordRecoveryError,
                          iconPath: Constants.icEmail,
                          cancelButtonLabel: l10n.closeLabel,
                          onTapCancelButton: Navigator.of(context).pop,
                        );
                      } else {
                        showDefaultBottomSheet(
                          title: l10n.thereWasSomeMistakeTitle,
                          iconPath: Constants.icWarning,
                          message: l10n.failurePasswordRecoveryError,
                          cancelButtonLabel: l10n.closeLabel,
                          onTapCancelButton: Navigator.of(context).pop,
                        );
                      }
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
