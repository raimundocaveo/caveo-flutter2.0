import 'package:flutter/material.dart';

import 'onboarding_view_controller.dart';

class OnboardingViewModel extends OnboardingProtocol {
  int _currentPage = 0;

  final PageController controller;

  OnboardingViewModel({required this.controller});

  @override
  int get currentPage => _currentPage;

  @override
  PageController get pageController => controller;

  @override
  double get valueProgressIndicator => 0.35 + _currentPage * 0.33;

  @override
  void didTapNextPage() {
    if (_currentPage == 2) {
      onTapOnboardingClose?.call();
    } else {
      controller.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.linear);
    }
  }

  @override
  void didTapSkipOnboarding() {
    onTapOnboardingClose?.call();
  }

  @override
  void onChangedPageView(int index) {
    _currentPage = index;
    notifyListeners();
  }
}
