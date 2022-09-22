import 'package:pdfx/pdfx.dart';

import '../../../support/utils/constants.dart';
import 'components/ripple.dart';
import 'registration_steps_view_controller.dart';

final List<Map> data = [
  {'title': 'Saldo Livre', 'icPath': Constants.caveoIconPath, 'state': 0},
  {'title': 'Convênio', 'icPath': Constants.caveoIconPath, 'state': 0},
  {'title': 'Educação', 'icPath': Constants.caveoIconPath, 'state': 1},
  {'title': 'Alimentação', 'icPath': Constants.caveoIconPath, 'state': 2},
];

final List<StageRegistration> mock = [
  StageRegistration(
    title: 'Coleta de documentos e emissão de certificado PF',
    iconName: 'icon',
    state: StageState.concluded,
  ),
  StageRegistration(
    title: 'CNPJ aberto',
    iconName: 'icon',
    state: StageState.concluded,
  ),
  StageRegistration(
    title: 'Inicio do processo de regularização do CNPJ',
    iconName: 'icon',
    state: StageState.working,
  ),
  StageRegistration(
    title: 'Emissão de certificado PJ',
    iconName: 'icon',
    state: StageState.notCompleted,
  ),
  StageRegistration(
    title: 'Cadastro da empresa do CRM',
    iconName: 'icon',
    state: StageState.notCompleted,
  ),
  StageRegistration(
    title: 'Cadastro da empresa no hospital',
    iconName: 'icon',
    state: StageState.notCompleted,
  ),
  StageRegistration(
    title: 'Inicio do processo de regularização do CNPJ',
    iconName: 'icon',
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
  final PdfController pdfController;

  RegistrationStepsViewModel({this.pdfController});

  @override
  PdfController get controller {
    return pdfController;
  }

  @override
  int get stageNumber => 2;

  @override
  List<StageRegistration> get steps => mock;
}
