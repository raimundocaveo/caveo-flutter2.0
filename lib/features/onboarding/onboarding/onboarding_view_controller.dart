import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/router/routes/auth_routes.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/utils/constants.dart';
import 'onboarding_view.dart';

abstract class OnboardingProtocol extends OnboardingViewModelProtocol {
  void Function()? onTapOnboardingClose;
}

class OnboardingViewController extends StatefulWidget {
  final OnboardingProtocol viewModel;

  const OnboardingViewController({super.key, required this.viewModel});

  @override
  State<OnboardingViewController> createState() =>
      _OnboardingViewControllerState();
}

class _OnboardingViewControllerState extends State<OnboardingViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    widget.viewModel.pageController.dispose();
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapOnboardingClose = () {
      _setStorageOnboarding();
      const LoginRoute().pushReplacement(context);
    };
  }

  Future<void> _setStorageOnboarding() async {
    final storage = Provider.of<StorageService>(context, listen: false);
    await storage.setSecureValue(
        key: Constants.isFirstAccessKeyStorage, value: 'false');
  }
}
