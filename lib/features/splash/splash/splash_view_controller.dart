import 'package:flutter/material.dart';

import '../../../api/routes/banking_routes.dart';
import '../../../shared/services/logger/logger.dart';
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
  Future<bool> verifyIfHasPermissions();
  Future<bool> verifyIfHasTerms();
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

    LoggerService.info(
      'Splash screen inicializada',
      metadata: const LoggerMetadata(
        resource: 'SplashViewController',
        additionalData: {'action': 'splash_init'},
      ),
    );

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

      LoggerService.info(
        'Redirecionando para tela de conexão',
        metadata: const LoggerMetadata(
          resource: 'SplashViewController',
          additionalData: {'action': 'navigation'},
          response: {'destination': 'connection_state'},
        ),
      );

      await Navigator.pushReplacementNamed(context, ConnectionFactory.route);
    };

    widget.viewModel.onHasSession = () async {
      LoggerService.info(
        'Usuário tem sessão ativa, processando navegação',
        metadata: const LoggerMetadata(
          resource: 'SplashViewController',
          additionalData: {'action': 'user_has_session'},
        ),
      );

      try {
        final bankAccountStatus =
            await GetBankAccountStatusUseCase(routes: BankingRoutes())
                .getBankAccountStatus();

        final remoteConfig = RemoteConfigProvider.instance;

        final isFeatureEnabled = remoteConfig
            .getBoolean(RemoteConfigValues.welcome_screen_banking.valueKey);

        if (!mounted) return;

        // Permissions logic removed

        final hasTerms = await widget.viewModel.verifyIfHasTerms();

        if (!mounted) return;

        if (hasTerms) {
          LoggerService.info(
            'Usuário precisa aceitar termos, redirecionando',
            metadata: const LoggerMetadata(
              resource: 'SplashViewController',
              additionalData: {'action': 'user_has_session'},
              response: {'destination': 'terms'},
            ),
          );
          await Navigator.pushReplacementNamed(context, '/terms');
          return;
        }

        final isPendingVerification =
            bankAccountStatus == BankAccountStatusEnum.pendingFaceRecognition ||
                bankAccountStatus == BankAccountStatusEnum.pendingContractSign;

        if (!isPendingVerification || !isFeatureEnabled) {
          LoggerService.info(
            'Redirecionando para home',
            metadata: LoggerMetadata(
              resource: 'SplashViewController',
              additionalData: {'action': 'user_has_session'},
              response: {
                'destination': 'home',
                'bank_account_status': bankAccountStatus.toString(),
                'banking_feature_enabled': isFeatureEnabled,
              },
            ),
          );
          await Navigator.pushReplacementNamed(
            context,
            HomeFactory.route,
          );

          return;
        }

        if (!mounted) return;

        LoggerService.info(
          'Redirecionando para onboarding bancário',
          metadata: LoggerMetadata(
            resource: 'SplashViewController',
            additionalData: {'action': 'user_has_session'},
            response: {
              'destination': 'banking_onboarding',
              'bank_account_status': bankAccountStatus.toString(),
              'banking_feature_enabled': isFeatureEnabled,
            },
          ),
        );

        await Navigator.pushReplacementNamed(
          context,
          BankingFactory.onboardingBankingRoute,
        );
      } on Exception catch (e) {
        LoggerService.error(
          'Erro durante processamento de sessão do usuário',
          error: e,
          metadata: const LoggerMetadata(
            resource: 'SplashViewController',
            additionalData: {'action': 'user_has_session'},
            response: {'destination': 'home_fallback'},
          ),
        );

        if (!mounted) return;

        await Navigator.pushReplacementNamed(context, HomeFactory.route);
      }
    };

    widget.viewModel.onHasNotSession = () async {
      if (!mounted) {
        return;
      }

      LoggerService.info(
        'Usuário não tem sessão ativa, redirecionando para login',
        metadata: const LoggerMetadata(
          resource: 'SplashViewController',
          additionalData: {'action': 'user_no_session'},
          response: {'destination': 'sign_in'},
        ),
      );

      await Navigator.pushReplacementNamed(context, SessionFactory.signInRoute);
    };

    widget.viewModel.goToOnboarding = () async {
      if (!mounted) {
        return;
      }

      LoggerService.info(
        'Redirecionando para onboarding',
        metadata: const LoggerMetadata(
          resource: 'SplashViewController',
          additionalData: {'action': 'navigation'},
          response: {'destination': 'onboarding'},
        ),
      );

      await Navigator.pushReplacementNamed(
        context,
        OnboardingFactory.onboardingRoute,
      );
    };
  }
}
