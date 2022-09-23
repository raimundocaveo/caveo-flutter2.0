import '../use_cases/get_step_use_case.dart';
import 'mock/timeline_data.dart';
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

  List<StageRegistration> stepsObj = [];

  final GetStepUseCaseProtocol getStepUseCase;

  RegistrationStepsViewModel({this.getStepUseCase});

  @override
  bool get isEmpty => _isEmpty ?? false;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  List<StageRegistration> get steps => stepsObj;

  void buildTimeline() {
    if (_stepNumber == 0) {
      _changeEmptyState(true);
      _changeLoadingStatus(false);

      return;
    }
    var count = 0;

    for (var element in TimelineData.data) {
      count++;

      if (count < _stepNumber) {
        stepsObj.add(StageRegistration(
          title: element['title'],
          iconName: element['iconName'],
          state: StageState.concluded,
        ));
      } else if (count > _stepNumber) {
        stepsObj.add(StageRegistration(
          title: element['title'],
          iconName: element['iconName'],
          state: StageState.notCompleted,
        ));
      } else {
        if (count == TimelineData.data.length) {
          stepsObj.add(StageRegistration(
            title: element['title'],
            iconName: element['iconName'],
            state: StageState.concluded,
          ));
        } else {
          stepsObj.add(StageRegistration(
            title: element['title'],
            iconName: element['iconName'],
            state: StageState.working,
          ));
        }
      }
    }
    _changeLoadingStatus(false);
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _changeEmptyState(bool isEmpty) {
    _isEmpty = isEmpty;
    notifyListeners();
  }

  @override
  void getStepRegistration() {
    _changeLoadingStatus(true);
    getStepUseCase.execute(
      success: (step) {
        _stepNumber = step.step;
        buildTimeline();
      },
      failure: (error) {
        onFailureGetStepRegistration?.call(error.description);
        _changeLoadingStatus(false);
      },
    );
  }

  @override
  Future<void> onRefresh() async {
    stepsObj.clear();
    getStepRegistration();
  }
}
