import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../use_cases/get_step_use_case.dart';
import 'models/step_registration.dart';
import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  int _stepNumber = 0;
  bool _isLoading = true;
  bool _hasFinished = true;
  List<StepRegistration> _steps = [];

  PageController? _pageScrollController;
  late AnimationController _lottieController;
  final _indicatorScrollController = AutoScrollController(axis: Axis.horizontal);

  RegistrationStepsViewModel({required this.getStepUseCase});

  final GetStepUseCaseProtocol getStepUseCase;

  @override
  int get stepNumber => _stepNumber;

  @override
  bool get isEmpty => _steps.isEmpty;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get hasFinished => _hasFinished;

  @override
  List<StepRegistration> get steps => _steps;

  @override
  PageController? get pageScrollController => _pageScrollController;

  @override
  AnimationController get lottieController => _lottieController;

  @override
  AutoScrollController get indicatorScrollController => _indicatorScrollController;

  @override
  set lottieController(AnimationController controller) => _lottieController = controller;

  @override
  void showConfettiAnimation() {
    lottieController.reset();
    lottieController.forward();
  }

  @override
  void getStepRegistration() {
    _changeLoadingStatus(true);
    getStepUseCase.execute(
      success: (result) {
        _steps = result.steps ?? [];

        if (result.currentStep != _steps.lastStepIndex) {
          _steps.removeLast();
          _hasFinished = false;
        }

        _stepNumber = result.currentStep;
        _pageScrollController = PageController(
          initialPage: steps.currentStepIndex ?? 0,
        );

        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetStepRegistration?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  @override
  void setStartIndicator() {
    indicatorScrollController.scrollToIndex(
      steps.currentStepIndex ?? steps.lastStepIndex,
      preferPosition: AutoScrollPosition.middle,
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
