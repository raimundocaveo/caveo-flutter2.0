import 'package:flutter/material.dart';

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

    widget.viewModel.onHasSession = () {
      if (mounted) Navigator.pushReplacementNamed(context, HomeFactory.route);
    };

    widget.viewModel.onHasNotSession = () {
      if (mounted) Navigator.pushReplacementNamed(context, SessionFactory.signInRoute);
    };

    widget.viewModel.goToOnboarding = () {
      if (mounted) Navigator.pushReplacementNamed(context, OnboardingFactory.onboardingRoute);
    };
  }
}
