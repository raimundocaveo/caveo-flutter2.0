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
  bool get isLastStep => stepNumber == steps.lastStepIndex;

  @override
  List<StepRegistration> get steps => _steps;

  @override
  AutoScrollController get indicatorScrollController => _indicatorScrollController;

  @override
  PageController? get pageScrollController => _pageScrollController;

  @override
  void getStepRegistration() {
    _changeLoadingStatus(true);
    getStepUseCase.execute(
      success: (result) {
        _steps = result.steps ?? [];
        _stepNumber = result.currentStep;
        _pageScrollController = PageController();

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

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Future<void> setStartIndicator() async {
    pageScrollController?.jumpToPage(steps.currentStepIndex ?? steps.lastStepIndex);
    // await indicatorScrollController.scrollToIndex(
    //   steps.currentStepIndex ?? steps.lastStepIndex,
    //   preferPosition: AutoScrollPosition.middle,
    // );
  }
}
