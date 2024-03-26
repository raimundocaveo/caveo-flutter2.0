import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../use_cases/get_step_use_case.dart';
import 'data_steps_timeline/timeline.dart';
import 'models/stage_registration.dart';
import 'models/step_registration.dart';
import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  final int _stepNumber = 0;
  bool? _isEmpty;
  bool? _isLoading;

  List<StepRegistration> _steps = [];
  List<StageRegistration> stages = [];
  List<Timeline> timeline = [];

  final _indicatorScrollController = AutoScrollController(axis: Axis.horizontal);
  final _pageScrollController = PageController();

  final GetStepUseCaseProtocol getStepUseCase;

  RegistrationStepsViewModel({required this.getStepUseCase});

  @override
  bool get isEmpty => _isEmpty ?? false;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  List<StageRegistration> get timelineStages => stages;

  @override
  List<StepRegistration> get steps => _steps;

  @override
  AutoScrollController get indicatorScrollController => _indicatorScrollController;

  @override
  PageController get pageScrollController => _pageScrollController;

  // void _buildTimeline() {
  //   var count = 0;

  //   if (_stepNumber == 0) {
  //     _changeEmptyState(true);
  //     _changeLoadingStatus(false);

  //     return;
  //   }

  //   for (Step step in Timeline.getData) {
  //     count++;

  //     if (count < _stepNumber) {
  //       stages.add(StageRegistration(
  //         title: step.title,
  //         iconName: step.iconPath,
  //         state: StageState.concluded,
  //       ));
  //     } else if (count > _stepNumber) {
  //       stages.add(StageRegistration(
  //         title: step.title,
  //         iconName: step.iconPath,
  //         state: StageState.notCompleted,
  //       ));
  //     } else if (count == Timeline.getData.length) {
  //       stages.add(StageRegistration(
  //         title: step.title,
  //         iconName: step.iconPath,
  //         state: StageState.concluded,
  //       ));
  //     } else {
  //       stages.add(StageRegistration(
  //         title: step.title,
  //         iconName: step.iconPath,
  //         state: StageState.working,
  //       ));
  //     }
  //   }
  //   _changeLoadingStatus(false);
  // }

  @override
  void getStepRegistration() {
    _changeLoadingStatus(true);
    getStepUseCase.execute(
      success: (steps) {
        _steps = steps;
        // _stepNumber = step.position;
        // _buildTimeline();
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
    stages.clear();
    getStepRegistration();
  }

  @override
  bool checkFinalPosition(int index) {
    return stages.length - 1 == index;
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _changeEmptyState(bool isEmpty) {
    _isEmpty = isEmpty;
    notifyListeners();
  }
}
