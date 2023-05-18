import '../../../shared/models/cliente_model.dart';
import '../../../shared/utils/cnpj.dart';
import '../../../support/extensions/string_formatter.dart';
import '../use_cases/get_all_hospitals_use_case.dart';
import 'select_hospital_view_controller.dart';

class SelectHospitalViewModel extends SelectHospitalProtocol {
  bool _isLoading = false;
  final String _textFilter = '';
  List<Cliente> hospitals = [];

  List<Cliente> listHospitals = [];

  final GetAllHospitalsUseCaseProtocol getAllHospitalsUseCase;

  SelectHospitalViewModel({required this.getAllHospitalsUseCase});

  @override
  bool get isLoading => _isLoading;

  @override
  void onChangedSearchTextInput(String searchedtext) {
    if (isNumeric(searchedtext)) {
      listHospitals = listHospitals
          .where((element) => element.documentNumber!.accentRemoval().contains(searchedtext.accentRemoval()))
          .toList();
    } else {
      listHospitals = listHospitals
          .where((element) => element.name!.accentRemoval().contains(searchedtext.accentRemoval()))
          .toList();
    }
    if (searchedtext.isEmpty) listHospitals = hospitals;
    notifyListeners();
  }

  bool isNumeric(String s) {
    return double.tryParse(s) != null;
  }

  @override
  void getAllHospitals() {
    _changeLoadingStatus(true);
    getAllHospitalsUseCase.execute(
      success: (allClients) {
        hospitals = allClients;
        listHospitals = hospitals;
        _changeLoadingStatus(false);
      },
      failure: (error) {},
    );
    // TODO: implement getAllHospitals
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  int get listLenght => listHospitals.length;

  @override
  String nameHospital(int index) {
    return listHospitals[index].name ?? '';
  }

  @override
  String cnpjHospital(int index) {
    return CNPJ.format(listHospitals[index].documentNumber ?? '') ?? '';
  }

  @override
  String abbvrHospital(int index) {
    return listHospitals[index].name?.substring(0, 2) ?? '';
  }

  @override
  String documentCompany(int index) {
    return listHospitals[index].documentNumber ?? '';
  }
}
