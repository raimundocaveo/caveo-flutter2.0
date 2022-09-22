import '../../../support/utils/constants.dart';
import '../use_cases/get_step_use_case.dart';
import 'components/ripple.dart';
import 'registration_steps_view_controller.dart';

final List<StageRegistration> mock = [
  StageRegistration(
    title: 'Coleta de documentos e emissão de certificado PF',
    iconName: Constants.icPages,
    state: StageState.concluded,
  ),
  StageRegistration(
    title: 'CNPJ aberto',
    iconName: Constants.icCertificate,
    state: StageState.concluded,
  ),
  StageRegistration(
    title: 'Inicio do processo de regularização do CNPJ',
    iconName: Constants.icMagnifier,
    state: StageState.working,
  ),
  StageRegistration(
    title: 'Protocolo do cadastro da empresa no CRM',
    iconName: Constants.icCheckPage,
    state: StageState.notCompleted,
  ),
  StageRegistration(
    title: 'Cadastro da empresa no CRM',
    iconName: Constants.icDoctor,
    state: StageState.notCompleted,
  ),
  StageRegistration(
    title: 'Cadastro da empresa no hospital',
    iconName: Constants.icPages,
    state: StageState.notCompleted,
  ),
  StageRegistration(
    title: 'Empresa regularizada',
    iconName: Constants.icTodo,
    state: StageState.notCompleted,
  ),
];

class StageRegistration {
  String title;
  String iconName;
  StageState state;

  StageRegistration({this.title, this.iconName, this.state});
}

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  int _stepNumber = 0;
  bool _isEmpty;
  bool _isLoading;

  List<StageRegistration> stepsObj = [];

  final GetStepUseCaseProtocol getStepUseCase;

  RegistrationStepsViewModel({
    this.getStepUseCase,
  });

  @override
  bool get isEmpty => _isEmpty ?? false;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  List<StageRegistration> get steps => stepsObj;

  @override
  void buildTimeline() {
    if (_stepNumber == 0) {
      _changeEmptyState(true);
      _changeLoadingStatus(false);

      return;
    }
    var count = 0;

    for (var element in mock) {
      count++;

      if (count < _stepNumber) {
        stepsObj.add(StageRegistration(
          title: element.title,
          iconName: element.iconName,
          state: StageState.concluded,
        ));
      } else if (count > _stepNumber) {
        stepsObj.add(StageRegistration(
          title: element.title,
          iconName: element.iconName,
          state: StageState.notCompleted,
        ));
      } else {
        if (count == 7) {
          stepsObj.add(StageRegistration(
            title: element.title,
            iconName: element.iconName,
            state: StageState.concluded,
          ));
        } else {
          stepsObj.add(StageRegistration(
            title: element.title,
            iconName: element.iconName,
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
