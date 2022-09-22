import '../../../support/utils/constants.dart';
import 'components/ripple.dart';
import 'registration_steps_view_controller.dart';

final List<StageRegistration> mock = [
  StageRegistration(
    title: 'Coleta de documentos e emissão de certificado PF',
    iconName: Constants.icPersonRounded,
    state: StageState.concluded,
  ),
  StageRegistration(
    title: 'CNPJ aberto',
    iconName: Constants.icPages,
    state: StageState.concluded,
  ),
  StageRegistration(
    title: 'Inicio do processo de regularização do CNPJ',
    iconName: Constants.icMagnifier,
    state: StageState.working,
  ),
  StageRegistration(
    title: 'Protocolo do cadastro da empresa no CRM',
    iconName: Constants.icMoneyHand,
    state: StageState.notCompleted,
  ),
  StageRegistration(
    title: 'Cadastro da empresa do CRM',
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
    iconName: Constants.icPersonRounded,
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
  final int stepNumber;
  bool _isEmpty;
  List<StageRegistration> stepsObj = [];

  RegistrationStepsViewModel({this.stepNumber});

  @override
  int get stageNumber => stepNumber;

  @override
  bool get isEmpty => _isEmpty ?? false;

  @override
  List<StageRegistration> get steps => stepsObj;

  @override
  void buildTimeline() {
    if (stageNumber == 0) {
      _changePlaceholder(true);
      return;
    }
    var count = 0;

    for (var element in mock) {
      count++;

      if (count < stepNumber) {
        stepsObj.add(StageRegistration(
          title: element.title,
          iconName: element.iconName,
          state: StageState.concluded,
        ));
      } else if (count > stepNumber) {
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
    _changePlaceholder(false);

    stageNumber;
  }

  void _changePlaceholder(bool isEmpty) {
    _isEmpty = isEmpty;
    notifyListeners();
  }
}
