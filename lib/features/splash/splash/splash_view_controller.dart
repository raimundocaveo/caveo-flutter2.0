import 'package:flutter/material.dart';

import '../../../shared/screens/home/main_view.dart';
import '../../onboarding/onboarding_factory.dart';
import '../../session/session_factory.dart';
import 'splash_view.dart';

abstract class SplashProtocol extends SplashViewModelProtocol {
  void Function()? onHasSession;
  void Function()? onTapOnboarding;
  void Function()? onHasNotSession;

  void verifyIfHasSession(BuildContext context);
}

class SplashViewController<ViewModel extends SplashProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const SplashViewController({super.key, required this.viewModel});

  @override
  State<SplashViewController> createState() => _SplashViewControllerState();
}

class _SplashViewControllerState extends State<SplashViewController> {
  @override
  void initState() {
    _bind();
    widget.viewModel.verifyIfHasSession(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SplashView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onHasSession = () {
      if (mounted) Navigator.pushReplacementNamed(context, MainView.route);
    };

    widget.viewModel.onHasNotSession = () {
      if (mounted) Navigator.pushReplacementNamed(context, SessionFactory.signInRoute);
    };

    widget.viewModel.onTapOnboarding = () {
      if (mounted) Navigator.pushReplacementNamed(context, OnboardingFactory.onboardingRoute);
    };
  }
}
