import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/enums/nav_client_flow.dart';
import '../components/client_list/client_list_view.dart';
import '../components/client_list/client_list_view_model.dart';
import '../use_cases/get_all_clients_use_case.dart';
import 'select_client_view_controller.dart';

class SelectClientViewModel extends SelectClientProtocol {
  bool? _isLoading;
  int _selectedIndex = 0;
  String _filterWord = '';
  List<Cliente>? _legalPerson;
  List<Cliente>? _naturalPerson;

  final Localization l10n;
  final String pageTitle;

  final GetAllClientsUseCaseProtocol getAllClientUseCase;
  final NavClientFlow navClientFlow;

  SelectClientViewModel({
    required this.navClientFlow,
    required this.pageTitle,
    required this.l10n,
    required this.getAllClientUseCase,
  });

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  String get appBarTitle => pageTitle;

  @override
  void didTapAddClient() {
    onTapAddClient?.call(_selectedIndex == 0);
  }

  @override
  void didTapClient(Cliente client) {
    if (navClientFlow == NavClientFlow.clientDetail) {
      onDetailsSelected?.call(client);
    } else if (navClientFlow == NavClientFlow.clientEdit) {
      onPopNavigation?.call(client);
    } else {
      onClientSelected?.call(client);
    }
  }

  @override
  void getAllClients() {
    _changeLoadingStatus(true);
    getAllClientUseCase.execute(
      success: (clients) {
        _legalPerson = clients.legalPerson;
        _naturalPerson = clients.naturalPerson;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetAllClients?.call(error.description);
      },
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  List<String> get personTypes {
    return [l10n.legalPersonLabel, l10n.naturalPersonLabel];
  }

  @override
  void updateTabIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  List<Cliente> get filteredByNameLegalPerson {
    return _legalPerson!.where((element) => element.name!.toLowerCase().contains(_filterWord.toLowerCase())).toList();
  }

  List<Cliente> get filteredByNameNaturalPerson {
    return _naturalPerson!.where((element) => element.name!.toLowerCase().contains(_filterWord.toLowerCase())).toList();
  }

  @override
  String get filterWord {
    return _filterWord;
  }

  @override
  void filter(String name) {
    _filterWord = name;
    notifyListeners();
  }

  @override
  ClientListViewModelProtocol get legalPersonListViewModel {
    return ClientListViewModel(clientList: filteredByNameLegalPerson);
  }

  @override
  ClientListViewModelProtocol get naturalPersonListViewModel {
    return ClientListViewModel(clientList: filteredByNameNaturalPerson);
  }

  @override
  bool get isButton => _selectedIndex == 0;
}
