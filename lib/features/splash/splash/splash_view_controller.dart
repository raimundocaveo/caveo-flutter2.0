import 'package:flutter/material.dart';

import '../../../shared/screens/auth/login.dart';
import '../../../shared/screens/onboarding/onboarding.dart';
import 'splash_view.dart';

abstract class SplashProtocol extends SplashViewModelProtocol {
  void Function(bool isFirstAccess) onGetIsFirstAccess;
  void Function(bool needUpdate) onGetUpdateVersion;
  void Function(String error) onFailureVersion;
}

class SplashViewController<ViewModel extends SplashProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const SplashViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<SplashViewController> createState() => _SplashViewControllerState();
}

class _SplashViewControllerState extends State<SplashViewController> {
  @override
  Widget build(BuildContext context) {
    return SplashView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onGetUpdateVersion = (needUpdate) {
      if (needUpdate == true) Onboarding();
      const Login();
    };
  }
}
