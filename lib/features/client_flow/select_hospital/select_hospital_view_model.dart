import '../../../shared/models/cliente_model.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/extensions/string_validations.dart';
import '../components/client_item/client_item_view.dart';
import '../components/client_item/client_item_view_model.dart';
import '../use_cases/get_all_hospitals_use_case.dart';
import 'select_hospital_view_controller.dart';

class SelectHospitalViewModel extends SelectHospitalProtocol implements ClientItemViewModelDelegate {
  bool _isLoading = false;
  String _searchedtext = '';
  List<Cliente> hospitals = [];

  final GetAllHospitalsUseCaseProtocol getAllHospitalsUseCase;

  SelectHospitalViewModel({required this.getAllHospitalsUseCase});

  @override
  bool get isLoading => _isLoading;

  @override
  List<ClientItemViewModelProtocol> get clientItemViewModels {
    return _filteredList.map((client) {
      return ClientItemViewModel(
        client: client,
        clientItemViewModelDelegate: this,
      );
    }).toList();
  }

  @override
  void onChangedSearchTextInput(String searchedtext) {
    _searchedtext = searchedtext;
    notifyListeners();
  }

  @override
  void didTapClient(String documentNumber) {
    onTapClient?.call(documentNumber);
  }

  @override
  void didTapSkipStep() {
    onTapSkipStep?.call();
  }

  @override
  void getAllHospitals() {
    _changeLoadingStatus(true);
    getAllHospitalsUseCase.execute(
      success: (allClients) {
        hospitals = allClients;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetAllHospitals?.call(error.description);
      },
    );
  }

  List<Cliente> get _filteredList {
    return hospitals.where(_clientPredicate).toList();
  }

  bool _clientPredicate(Cliente client) {
    var expression = '';

    if (_searchedtext.isNumeric) {
      expression = client.documentNumber ?? '';
    } else {
      expression = client.name ?? '';
    }
    return expression.accentRemoval().contains(_searchedtext.accentRemoval());
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
