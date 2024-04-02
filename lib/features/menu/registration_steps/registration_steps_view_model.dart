import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../use_cases/get_step_use_case.dart';
import 'models/step_registration.dart';
import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  bool? _isLoading;
  int _stepNumber = 0;
  List<StepRegistration> _steps = [];

  PageController? _pageScrollController;
  late AnimationController _lottieController;
  final _indicatorScrollController = AutoScrollController(axis: Axis.horizontal);

  RegistrationStepsViewModel({required this.getStepUseCase});

  final GetStepUseCaseProtocol getStepUseCase;
  @override
  bool get isEmpty => _steps.isEmpty;

  @override
  int get stepNumber => _stepNumber;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  // TODO: Voltar para 'stepNumber == steps.lastStepIndex'
  bool get isLastStep => true;

  @override
  List<StepRegistration> get steps => _steps;

  @override
  PageController? get pageScrollController => _pageScrollController;

  @override
  AutoScrollController get indicatorScrollController => _indicatorScrollController;

  @override
  AnimationController get lottieController => _lottieController;

  @override
  set lottieController(AnimationController controller) {
    _lottieController = controller;
  }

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
        _stepNumber = result.currentStep;
        _pageScrollController = PageController(
          initialPage: steps.currentStepIndex ?? steps.lastStepIndex,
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
  Future<void> onRefresh() async {
    _steps.clear();
    getStepRegistration();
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
