import '../use_cases/get_step_use_case.dart';
import 'mock/timeline.dart';
import 'registration_steps_view_controller.dart';

class StageRegistration {
  String title;
  String iconName;
  StageState state;

  StageRegistration({this.title, this.iconName, this.state});
}

enum StageState { concluded, working, notCompleted }

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  int _stepNumber = 0;
  bool _isEmpty;
  bool _isLoading;
  List<StageRegistration> stages = [];

  final GetStepUseCaseProtocol getStepUseCase;

  RegistrationStepsViewModel({this.getStepUseCase});

  @override
  bool get isEmpty => _isEmpty ?? false;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  List<StageRegistration> get timelineStages => stages;

  void _buildTimeline() {
    var count = 0;

    if (_stepNumber == 0) {
      _changeEmptyState(true);
      _changeLoadingStatus(false);

      return;
    }

    for (var element in Timeline.data) {
      count++;

      if (count < _stepNumber) {
        stages.add(StageRegistration(
          title: element['title'],
          iconName: element['iconName'],
          state: StageState.concluded,
        ));
      } else if (count > _stepNumber) {
        stages.add(StageRegistration(
          title: element['title'],
          iconName: element['iconName'],
          state: StageState.notCompleted,
        ));
      } else if (count == Timeline.data.length) {
        stages.add(StageRegistration(
          title: element['title'],
          iconName: element['iconName'],
          state: StageState.concluded,
        ));
      } else {
        stages.add(StageRegistration(
          title: element['title'],
          iconName: element['iconName'],
          state: StageState.working,
        ));
      }
    }
    _changeLoadingStatus(false);
  }

  @override
  void getStepRegistration() {
    _changeLoadingStatus(true);
    getStepUseCase.execute(
      success: (step) {
        _stepNumber = step.position;
        _buildTimeline();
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
