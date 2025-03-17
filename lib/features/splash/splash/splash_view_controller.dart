import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/utils/constants.dart';
import '../../banking/banking_factory.dart';
import '../../banking/use_cases/get_bank_account_status_use_case.dart';
import '../../connection/di/connection_factory.dart';
import '../../home/home_factory.dart';
import '../../onboarding/onboarding_factory.dart';
import '../../session/session_factory.dart';
import 'splash_view.dart';

abstract class SplashProtocol extends SplashViewModelProtocol {
  void Function()? onHasSession;
  void Function()? goToOnboarding;
  void Function()? goToConnectionState;

  void Function()? onHasNotSession;

  void verifyIfHasSession(BuildContext context);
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
    widget.viewModel.goToConnectionState = () {
      if (mounted) Navigator.pushReplacementNamed(context, ConnectionFactory.route);
    };

    widget.viewModel.onHasSession = () async { 
      final storage = context.read<StorageService>();
      final isFirstTimeSeeingOnboardingBankingStorage = await storage.getSecureValue(key: Constants.isFirstTimeSeeingOnboardingBankingStorage);
      final bankAccountStatus = await GetBankAccountStatusUseCase(routes: BankingRoutes()).getBankAccountStatus();

      if(!mounted) return;

      if(bankAccountStatus != BankAccountStatusEnum.pendingFaceRecognition && bankAccountStatus != BankAccountStatusEnum.pendingContractSign || isFirstTimeSeeingOnboardingBankingStorage == 'false') {
        await Navigator.pushReplacementNamed(context, HomeFactory.route);
        return;
      }

      if(isFirstTimeSeeingOnboardingBankingStorage == null) {
        await storage.setSecureValue(key: Constants.isFirstTimeSeeingOnboardingBankingStorage, value: 'false');
      }

      if(!mounted) return;

      await Navigator.pushReplacementNamed(context, BankingFactory.onboardingBankingRoute);
    };

    widget.viewModel.onHasNotSession = () {
      if (mounted) Navigator.pushReplacementNamed(context, SessionFactory.signInRoute);
    };

    widget.viewModel.goToOnboarding = () {
      if (mounted) Navigator.pushReplacementNamed(context, OnboardingFactory.onboardingRoute);
    };
  }
}
