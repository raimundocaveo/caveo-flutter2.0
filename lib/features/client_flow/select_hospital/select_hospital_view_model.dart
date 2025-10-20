import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../models/client.dart';
import '../../../models/company_data.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/extensions/string_validations.dart';
import '../components/client_item/client_item_view.dart';
import '../components/client_item/client_item_view_model.dart';
import '../use_cases/get_all_hospitals_use_case.dart';
import 'select_hospital_view_controller.dart';

class SelectHospitalViewModel extends SelectHospitalProtocol
    implements ClientItemViewModelDelegate {
  bool _isLoading = false;
  String _searchedtext = '';
  final _hospitals = List<Client>.empty(growable: true);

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
  void didTapClient(Client client) {
    final companyData = CompanyData(
      openning: client.opening,
      situation: client.situation ?? '',
      name: client.name,
      comercialName: client.commercialName,
      city: client.city,
      cnpj: client.documentNumber,
      number: client.number,
      uf: client.uf,
      neighbourhood: client.neighborhood ?? '',
      zipCode: client.zipCode,
      street: client.street,
      municipalIbgeCode: client.municipalIbgeCode,
      municipalRegistration: client.municipalIbgeCode,
      stateRegistration: client.stateRegistration,
    );
    onTapClient?.call(companyData);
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
        _hospitals.clear();
        _hospitals.addAll(allClients);
        _changeLoadingStatus(false);
      },
      failure: (error) async {
        await Sentry.captureException(error);
        onFailureGetAllHospitals?.call(error.description);
      },
    );
  }

  List<Client> get _filteredList {
    return _hospitals.where(_clientPredicate).toList();
  }

  bool _clientPredicate(Client client) {
    var expression = '';

    if (_searchedtext.isNumeric) {
      expression = client.documentNumber;
    } else {
      expression = client.name;
    }
    return expression.accentRemoval().contains(_searchedtext.accentRemoval());
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
