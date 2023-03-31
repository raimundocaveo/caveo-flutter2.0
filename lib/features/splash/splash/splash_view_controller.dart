import 'package:flutter/material.dart';

import '../../../shared/screens/home/main_view.dart';
import '../../../support/components/update_dialog.dart';
import '../../onboarding/onboarding_factory.dart';
import '../../session/session_factory.dart';
import 'splash_view.dart';
import 'splash_view_model.dart';

abstract class SplashProtocol extends SplashViewModelProtocol {
  void Function(AppState state)? onSuccessVerifyAppState;

  void updateToNewerVersion();
  void verifyAppState(BuildContext context);
}

class SplashViewController<ViewModel extends SplashProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/splash';

  const SplashViewController({super.key, required this.viewModel});

  @override
  State<SplashViewController> createState() => _SplashViewControllerState();
}

class _SplashViewControllerState extends State<SplashViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.verifyAppState(context);
  }

  @override
  Widget build(BuildContext context) {
    return SplashView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSuccessVerifyAppState = (appState) {
      switch (appState) {
        case AppState.isFirstAccess:
          Navigator.pushReplacementNamed(context, OnboardingFactory.onboardingRoute);
          break;
        case AppState.needToSignIn:
          Navigator.pushReplacementNamed(context, SessionFactory.signInRoute);
          break;
        case AppState.authenticated:
          _pushReplacementTo(const MainView());
          break;
        case AppState.needToUpdate:
          _showNeedToUpdateAlert();
      }
    };
  }

  void _pushReplacementTo(StatefulWidget page) {
    final route = MaterialPageRoute(builder: (_) => page);

    Navigator.pushReplacement(context, route);
  }

  void _showNeedToUpdateAlert() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => UpdateDialog(action: widget.viewModel.updateToNewerVersion),
    );
  }
}
