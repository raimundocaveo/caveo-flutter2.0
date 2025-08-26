import 'package:flutter/material.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../../banking/banking_factory.dart';
import '../../banking/use_cases/get_bank_account_status_use_case.dart';
import '../../connection/di/connection_factory.dart';
import '../../home/home_factory.dart';
import '../../onboarding/onboarding_factory.dart';
import '../../session/session_factory.dart';
import 'splash_view.dart';

abstract class SplashProtocol extends SplashViewModelProtocol {
  Future<void> Function()? onHasSession;
  Future<void> Function()? goToOnboarding;
  Future<void> Function()? goToConnectionState;

  Future<void> Function()? onHasNotSession;

  void verifyIfHasSession(BuildContext context);
  Future<bool> verifyIfHasTerms();
  Future<void> Function()? initTracking;
}

class SplashViewController extends StatefulWidget {
  final SplashProtocol viewModel;

  const SplashViewController({super.key, required this.viewModel});

  @override
  State<SplashViewController> createState() => _SplashViewControllerState();
}

class _SplashViewControllerState extends State<SplashViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.verifyIfHasSession(context);
  }

  @override
  Widget build(BuildContext context) {
    return SplashView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToConnectionState = () async {
      if (!mounted) return;

      await Navigator.pushReplacementNamed(context, ConnectionFactory.route);
    };

    widget.viewModel.onHasSession = () async {
      try {
        final bankAccountStatus = await GetBankAccountStatusUseCase(routes: BankingRoutes()).getBankAccountStatus();

        final remoteConfig = RemoteConfigProvider.instance;

        final isFeatureEnabled = remoteConfig.getBoolean(RemoteConfigValues.welcome_screen_banking.valueKey);

        final hasTerms = await widget.viewModel.verifyIfHasTerms();

        if (!mounted) return;

        if (hasTerms) {
          await Navigator.pushReplacementNamed(context, '/terms');
          return;
        }

        final isPendingVerification = bankAccountStatus == BankAccountStatusEnum.pendingFaceRecognition || bankAccountStatus == BankAccountStatusEnum.pendingContractSign;

        if (!isPendingVerification || !isFeatureEnabled) {
          await Navigator.pushReplacementNamed(
            context,
            '/digital_certificate_personal',
          );

          return;
        }

        if (!mounted) return;

        await Navigator.pushReplacementNamed(
          context,
          BankingFactory.onboardingBankingRoute,
        );
      } on Exception catch (e, s) {
        debugPrint('error: $e');

        debugPrint('stack trace: $s');

        if (!mounted) return;

        await Navigator.pushReplacementNamed(context, HomeFactory.route);
      }
    };

    // widget.viewModel.onHasSession = () async {
    //   final bankAccountStatus =
    //       await GetBankAccountStatusUseCase(routes: BankingRoutes())
    //           .getBankAccountStatus();

    //   final remoteConfig = RemoteConfigProvider.instance;

    //   final isFeatureEnabled = remoteConfig
    //       .getBoolean(RemoteConfigValues.welcome_screen_banking.valueKey);

    //   if (!mounted) return;

    //   final isPendingVerification =
    //       bankAccountStatus == BankAccountStatusEnum.pendingFaceRecognition ||
    //           bankAccountStatus == BankAccountStatusEnum.pendingContractSign;

    //   if (!isPendingVerification || !isFeatureEnabled) {
    //     await Navigator.pushReplacementNamed(
    //         context, '/digital_certificate_personal');
    //     return;
    //   }

    //   if (!mounted) return;

    //   await Navigator.pushReplacementNamed(
    //       context, BankingFactory.onboardingBankingRoute);
    // };

    widget.viewModel.onHasNotSession = () async {
      if (!mounted) {
        return;
      }

      await Navigator.pushReplacementNamed(context, SessionFactory.signInRoute);
    };

    widget.viewModel.goToOnboarding = () async {
      if (!mounted) {
        return;
      }

      await Navigator.pushReplacementNamed(
        context,
        OnboardingFactory.onboardingRoute,
      );
    };
  }
}
