import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/enums/nav_client_flow.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/event_trigger.dart';
import '../../register_person/di/register_person_factory.dart';
import '../client_flow_factory.dart';
import '../components/client_list/client_list_view.dart';
import '../components/client_list/client_list_view_model.dart';
import '../use_cases/get_all_clients_use_case.dart';
import 'select_client_view_controller.dart';

class SelectClientViewModel extends SelectClientProtocol {
  bool? _isLoading;
  int _selectedIndex = 0;
  String _filterWord = '';
  String? _currentTypePerson;
  late List<Cliente> _legalPerson;
  late List<Cliente> _naturalPerson;

  final String pageTitle;
  final Localization l10n;
  final NavClientFlow navClientFlow;
  final GetAllClientsUseCaseProtocol getAllClientUseCase;

  SelectClientViewModel({
    required this.navClientFlow,
    required this.pageTitle,
    required this.l10n,
    required this.getAllClientUseCase,
  });

  @override
  String get appBarTitle => pageTitle;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  String get currentTypePerson => _currentTypePerson ?? '';

  @override
  ClientListViewModelProtocol get personListViewModel {
    return ClientListViewModel(clientList: _filteredByNamePersonList);
  }

  @override
  void filter(String name) {
    _filterWord = name;
    notifyListeners();
  }

  @override
  void didTapLegalPerson() {
    _currentTypePerson = l10n.legalPersonLabel;
    updateTabIndex(0);
  }

  @override
  void didTapNaturalPerson() {
    _currentTypePerson = l10n.naturalPersonLabel;
    updateTabIndex(1);
  }

  @override
  void didTapAddClient() {
    if (_selectedIndex == 0) {
      onTapAddClient?.call(ClientFlowFactory.selectHospitalRoute);
    } else {
      onTapAddClient?.call(RegisterPersonFactory.route);
    }
  }

  @override
  void updateTabIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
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
        EventTrigger.triggerEvent(event: Event.visualizou_clientes);
        _legalPerson = clients.legalPerson;
        _naturalPerson = clients.naturalPerson;
        _currentTypePerson = l10n.legalPersonLabel;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetAllClients?.call(error.description);
      },
    );
  }

  List<Cliente> get _filteredByNamePersonList {
    final personList = <Cliente>[];

    if (_currentTypePerson == l10n.legalPersonLabel) {
      personList.addAll(_legalPerson);
    } else {
      personList.addAll(_naturalPerson);
    }

    return personList.where((person) {
      final personName = person.name ?? '';

      return personName.accentRemoval().contains(_filterWord.accentRemoval());
    }).toList();
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
